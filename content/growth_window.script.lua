local react=ug_require("::/gui/main/react.lua")
local builtin=ug_require("::/gui/main/builtin.lua")
local windowUtil=ug_require("::/gui/entity_window/entity_window_util.tl")
local windows=ug_require("::/gui/entity_window/make_entity_window.tl")
local util=ug_require("::/scripts/util.tl")
local ui=ug_require("spy_industry_evolution::/growth_ui.script.lua")

local function industryForConstruction(entity)
  local con=entity and entity>=0 and api.engine.entityExists(entity) and
    api.engine.getComponent(entity,api.type.ComponentType.CONSTRUCTION)
  for _,child in ipairs(con and con.subconstructions or {}) do
    local industry=api.engine.entityExists(child) and
      api.engine.getComponent(child,api.type.ComponentType.INDUSTRY)
    if industry and industry.construction==entity then return child,con end
  end
  return nil,con
end
local function nativeSubconstructions(con)
  local CT=api.type.ComponentType
  local count,first=0,nil
  -- The native construction window lists warehouses, industries, stations and
  -- depots. This path is only used after ruling out an actual industry.
  for _,entity in ipairs(con and con.subconstructions or {}) do
    if api.engine.entityExists(entity) and (api.engine.getComponent(entity,CT.WAREHOUSE) or
      api.engine.getComponent(entity,CT.INDUSTRY) or api.engine.getComponent(entity,CT.STATION) or
      api.engine.getComponent(entity,CT.VEHICLE_DEPOT)) then
      count=count+1;first=first or entity
    end
  end
  return count,first
end

local GrowthTab=react.RegisterRecipe("SpyIndustryGrowthTab",function(param)
  local industry=industryForConstruction(param.keyEntity)
  local children={}
  if industry then children[1]=ui.Panel{entityId=industry,gameCtx=param.gameCtx,showCalloutOnRightSide=false} end
  -- This is the top content in a tab, matching industry/station-group pages.
  -- The native first flag selects the straight corner below the tab header.
  return builtin.BoxLayout{children={windowUtil.ContentWidgetScrollContainer(children,true)}}
end)

local function entityWindowFn(capture,entity,tag,gameCtx,isMapEditor,isSandboxMode,setActionFnAndProxy,closeConditionAndProxy)
  local industry,con=industryForConstruction(entity)
  local result
  if capture and capture.original then
    result=util.useFn(capture.original)(capture.originalParams,entity,tag,gameCtx,isMapEditor,isSandboxMode,
      setActionFnAndProxy,closeConditionAndProxy)
    -- Preserve custom windows that do not use the game's construction tabs.
    if not industry or not result or result.recipe~=windows.ConstructionWindow then return result end
  else
    if not industry then
      if not con then return nil end
      local count,first=nativeSubconstructions(con)
      if count<=1 then
        -- Skip the construction script to avoid recursively invoking this wrapper.
        -- With no native child page, the game supplies its empty-construction UI.
        return windows.makeEntityWindowContent(first or entity,gameCtx,isMapEditor,isSandboxMode,true,
          setActionFnAndProxy,closeConditionAndProxy,nil)
      end
    end
    local action=windows.makeSetActionFnWithCombinedKey(windows.ConstructionWindow,setActionFnAndProxy)
    result={recipe=windows.ConstructionWindow,param={meta={tag=tag.."con"},keyEntity=entity,gameCtx=gameCtx,
      isMapEditor=isMapEditor,isSandboxMode=isSandboxMode,setActionFn=action.fn,setActionFn_compareProxy=action.proxy},
      fallbackTitle=industry and _("growth_title") or _("Construction"),replacedEntity=entity}
  end
  closeConditionAndProxy=closeConditionAndProxy or {nil,nil}
  -- Resource isIndustry flags alone never qualify for an Evolution tab.
  if industry then
    local tabs=result.param.customTabs or {};result.param.customTabs=tabs
    tabs[#tabs+1]={entity=entity,name=_("growth_tab_title"),description=_("growth_tab_title"),subconstructionIndex=-1,sortKey=6001,
      customTabData={recipe=GrowthTab,param={meta={tag=tag.."growth"},keyEntity=entity,gameCtx=gameCtx},
        fallbackTitle=_("growth_title"),autoCloseCondition=closeConditionAndProxy[1],autoCloseCondition_compareProxy=closeConditionAndProxy[2]}}
  end
  result.autoCloseCondition=closeConditionAndProxy[1]
  result.autoCloseCondition_compareProxy=closeConditionAndProxy[2]
  return result
end
function data() return {entityWindowFn=entityWindowFn} end
