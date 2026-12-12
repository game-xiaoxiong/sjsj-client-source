package func.nation.build
{
   import control.MoneyControl;
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.nation.UnitedNationsModule;
   import func.nation.UnitedNationsXMLData;
   import net.protocol.nation.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class OneUnitedNationsDonateItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_textMissionDesc:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_textHonorText:F_label;
      
      private var m_mcHasDonate:MovieClip;
      
      private var m_mcItemIcon:F_absGrid;
      
      private var m_donateInfo:UnitedNationsDonateInfo;
      
      public function OneUnitedNationsDonateItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_textMissionDesc = new F_label(m_content["fla_textMissionDesc"] as TextField);
         m_textHonorText = new F_label(m_content["fla_textHonorText"] as TextField);
         m_btnConfirm = new F_button(m_content["fla_btnConfirm"] as SimpleButton);
         m_mcItemIcon = new F_absGrid(0,m_content["fla_mcItemIcon"] as MovieClip);
         m_mcHasDonate = m_content["fla_mcHasDonate"];
         m_btnConfirm.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:Boolean = false;
         if(this.m_donateInfo && this.m_donateInfo.state == 0)
         {
            _loc3_ = GameData.g_propList.getProp(this.m_donateInfo.itemId);
            _loc2_ = true;
            if(_loc3_.ItemKind1 == 0)
            {
               if(MoneyControl.getInstance().getMoneyByType(this.m_donateInfo.itemId) < this.m_donateInfo.itemNumber)
               {
                  _loc2_ = false;
               }
            }
            else if(_loc3_.ItemKind1 == 17)
            {
               if(KingdomDataControl.getInstance().getRealResNumByType(_loc3_.itemId) < this.m_donateInfo.itemNumber)
               {
                  _loc2_ = false;
               }
            }
            else if(_loc3_.ItemKind1 == 13)
            {
               switch(this.m_donateInfo.itemId - 6)
               {
                  case 0:
                     if(GameData.me.token_num < this.m_donateInfo.itemNumber)
                     {
                        _loc2_ = false;
                     }
                     break;
                  case 1:
                     if(GameData.me.woodL < this.m_donateInfo.itemNumber)
                     {
                        _loc2_ = false;
                     }
                     break;
                  case 3:
                     if(GameData.me.foodL < this.m_donateInfo.itemNumber)
                     {
                        _loc2_ = false;
                     }
               }
            }
            else if(!(_loc3_.ItemKind1 == 15 || _loc3_.ItemKind1 == 1))
            {
               if(DataBackpackControl.getInstance().getCountBySubType(this.m_donateInfo.itemId) < this.m_donateInfo.itemNumber)
               {
                  _loc2_ = false;
               }
            }
            if(!_loc2_)
            {
               PromptControl.getInstance().autoDestroyText("捐献物品不足");
               return;
            }
            Send.requestDonate(this.m_donateInfo.index);
         }
         else if(this.m_donateInfo.state > 0)
         {
            PromptControl.getInstance().autoDestroyText("今天已经捐献过");
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = this.m_index + 2 * UnitedNationsModule.getInstance().donatePage;
         var _loc2_:UnitedNationsDonateInfo = UnitedNationsModule.getInstance().getDonateByIndex(_loc1_);
         if(_loc2_)
         {
            this.m_content.visible = true;
            m_donateInfo = _loc2_;
            this.m_textMissionDesc.text = _loc2_.desc;
            m_textHonorText.text = UnitedNationsXMLData.getInstance().getHonorDescribeByDonateInfo(_loc2_);
            this.m_btnConfirm.visible = true;
            if(_loc2_.state == 0)
            {
               this.m_btnConfirm.visible = true;
               m_mcHasDonate.visible = false;
            }
            else
            {
               this.m_btnConfirm.visible = false;
               m_mcHasDonate.visible = true;
            }
            m_mcItemIcon.addOrUpdateIcon(GameData.g_propList.getProp(_loc2_.itemId));
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

