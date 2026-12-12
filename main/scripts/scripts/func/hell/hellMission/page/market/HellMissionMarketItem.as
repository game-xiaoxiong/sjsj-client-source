package func.hell.hellMission.page.market
{
   import control.data.DataBackpackControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fashionRoom.FashionDataControl;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapLevelConfigData;
   import func.hell.hellMap.data.HellMapLevelConfigDataItem;
   import func.hell.hellMap.protocal.HellMapSend;
   import func.orbment.OrbmentModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   
   public class HellMissionMarketItem
   {
      
      private const LEVEL_NAMES:Array = ["仇恨","敌对","冷淡","中立","友好","尊敬","崇敬","崇拜"];
      
      private var m_content:MovieClip;
      
      private var m_data:HellItemData;
      
      private var m_icon:F_absGrid;
      
      private var m_type:F_itemType;
      
      private var m_buy:F_button;
      
      private var m_price:F_label;
      
      private var m_nationName:F_label;
      
      private var m_repLevel:F_label;
      
      private var m_mcLimit:MovieClip;
      
      public function HellMissionMarketItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_icon = new F_absGrid(1,m_content["fla_mcIcon"] as MovieClip);
         m_type = new F_itemType(m_content["fla_mcType"] as MovieClip);
         m_price = new F_label(m_content["fla_txtPrice"] as TextField);
         m_nationName = new F_label(m_content["fla_txtNation"] as TextField);
         m_repLevel = new F_label(m_content["fla_txtLevel"] as TextField);
         m_buy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_buy.addEventListener("click",onClickBuy);
         m_mcLimit = m_content["fla_mcLimit"];
         m_mcLimit.visible = false;
         m_mcLimit.mouseChildren = false;
         m_mcLimit.mouseEnabled = false;
      }
      
      private function onClickBuy(param1:MouseEvent) : void
      {
         if(m_data == null)
         {
            return;
         }
         if(m_data.PackReward)
         {
            for each(var _loc2_:PropBaseData in m_data.PackReward.rawList)
            {
               if(checkFull(_loc2_))
               {
                  return;
               }
            }
         }
         HellMapSend.request_hell_map_exchange(m_data.ExchangeId);
      }
      
      private function checkFull(param1:PropBaseData) : Boolean
      {
         switch(int(param1.ItemKind1) - 1)
         {
            case 0:
               if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
               {
                  PromptControl.getInstance().autoDestroyText("你的时装背包满了，请整理后再来购买物品");
                  return true;
               }
               break;
            case 14:
               if(OrbmentModule.getInstance().isItemFull(param1.itemId,param1.curHeapNum))
               {
                  PromptControl.getInstance().autoDestroyText("你的这种星魂石已达上限了");
                  return true;
               }
               break;
            default:
               if(!DataBackpackControl.getInstance().validateCanPutBySubTypeAndCount(param1.itemId,param1.curHeapNum))
               {
                  PromptControl.getInstance().autoDestroyText("你的背包满了，请整理后再来购买物品");
                  return true;
               }
         }
         return false;
      }
      
      public function resetItem(param1:HellItemData = null) : void
      {
         if(param1 == null)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_data = param1;
         m_price.text = String(param1.Cost);
         var _loc5_:String = "";
         switch(m_data.Camp - 1)
         {
            case 0:
               _loc5_ = "加入魏国";
               break;
            case 1:
               _loc5_ = "加入蜀国";
         }
         m_nationName.text = _loc5_;
         m_nationName.visible = false;
         var _loc3_:int = HellMapControl.getInstance().funcData.reputation;
         var _loc6_:HellMapLevelConfigDataItem = HellMapLevelConfigData.getInstance().getItemByReputation(_loc3_);
         var _loc4_:int = _loc6_.id;
         var _loc2_:HellMapLevelConfigDataItem = HellMapLevelConfigData.getInstance().getItem(param1.ReqLevel);
         if(_loc2_)
         {
            m_repLevel.text = _loc2_.titleName;
         }
         else
         {
            m_repLevel.text = "未配置" + param1.ReqLevel;
         }
         m_type.setIcon("SJ_Money_Type_Copper");
         if(m_data.PackReward && m_data.PackReward.rawList && m_data.PackReward.rawList.length >= 1)
         {
            m_icon.addOrUpdateIcon(m_data.PackReward.rawList[0]);
         }
         if(m_data.ReqLevel > _loc4_)
         {
            m_buy.enabled = false;
         }
         else
         {
            m_buy.enabled = true;
         }
         if(m_data.IsOnce == 0)
         {
            m_mcLimit.visible = false;
         }
         else
         {
            m_mcLimit.visible = true;
         }
      }
      
      public function updateIcon(param1:int) : void
      {
         if(m_icon)
         {
            m_icon.render(param1);
         }
      }
   }
}

