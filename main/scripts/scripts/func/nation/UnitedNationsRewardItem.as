package func.nation
{
   import control.data.DataBackpackControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fashionRoom.FashionDataControl;
   import func.orbment.OrbmentModule;
   import net.protocol.nation.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   
   public class UnitedNationsRewardItem
   {
      
      private const LEVEL_NAMES:Array = ["仇恨","敌对","冷淡","中立","友好","尊敬","崇敬","崇拜"];
      
      private var m_content:MovieClip;
      
      private var m_data:UNRewardItemData;
      
      private var m_icon:F_absGrid;
      
      private var m_type:F_itemType;
      
      private var m_buy:F_button;
      
      private var m_price:F_label;
      
      private var m_nationName:F_label;
      
      private var m_repLevel:F_label;
      
      public function UnitedNationsRewardItem(param1:MovieClip)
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
      }
      
      private function onClickBuy(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         if(checkFull(m_data.rewardData))
         {
            return;
         }
         var _loc2_:int = m_data.counterId;
         if(_loc2_ != 0)
         {
            _loc3_ = UnitedNationsModule.getInstance().getLimitTimesByIndex(_loc2_);
            if(_loc3_ <= 0)
            {
               if(_loc2_ == 21 || _loc2_ == 18 || _loc2_ == 19 || _loc2_ == 20)
               {
                  PromptControl.getInstance().autoDestroyText("该物品在本国只能购买一次");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("该物品今天已达购买次数上限");
               }
               return;
            }
         }
         Send.requestBuy(m_data.rewardId);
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
      
      public function resetItem(param1:UNRewardItemData = null) : void
      {
         var _loc3_:String = null;
         if(param1 == null)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_data = param1;
         m_price.text = String(param1.price);
         switch(m_data.nationId - 1)
         {
            case 0:
               _loc3_ = "加入魏国";
               break;
            case 1:
               _loc3_ = "加入蜀国";
               break;
            case 2:
               _loc3_ = "加入吴国";
               break;
            case 3:
               _loc3_ = "加入群雄";
         }
         m_nationName.text = _loc3_;
         m_nationName.visible = false;
         m_repLevel.text = LEVEL_NAMES[m_data.nationLv - 1];
         switch(m_data.priceType - 1)
         {
            case 0:
               m_type.setIcon("SJ_Money_Type_Copper");
               break;
            case 1:
               m_type.setIcon("SJ_Money_Type_BindCopper");
               break;
            case 2:
               m_type.setIcon("SJ_Money_Type_Gold");
         }
         m_icon.addOrUpdateIcon(m_data.rewardData);
         var _loc2_:int = int(UnitedNationsModule.getInstance().priData[1]);
         if(m_data.nationId != _loc2_)
         {
            m_buy.visible = false;
         }
         else
         {
            m_buy.visible = true;
         }
         if(m_data.nationLv > int(UnitedNationsModule.getInstance().repLevel["level"]))
         {
            m_buy.enabled = false;
         }
         else
         {
            m_buy.enabled = true;
         }
      }
   }
}

