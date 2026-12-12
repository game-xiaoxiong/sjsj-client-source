package func.anniversary.blessingWall
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.blessingWall.BlessingWallControl;
   import net.protocol.blessing.Send;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class AnniversaryBlessingRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGetReward:F_button;
      
      private var m_mcItem:F_absGrid;
      
      private var m_textDay:F_label;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_day:int;
      
      public function AnniversaryBlessingRewardItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_btnGetReward = new F_button(m_content["fla_btnGetReward"] as SimpleButton);
         m_mcItem = new F_absGrid(1,m_content["fla_mcItem"] as MovieClip);
         m_textDay = new F_label(m_content["fla_textDay"] as TextField);
         m_mcHasGet = m_content["fla_mcHasGet"];
         m_btnGetReward.addEventListener("click",onGetReward);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         Send.requestBlessing(this.m_day);
      }
      
      public function setDayAndStatus(param1:int, param2:int) : void
      {
         m_day = param1;
         this.m_textDay.text = "第" + param1 + "天";
         var _loc3_:TextFormat = m_textDay.textField.defaultTextFormat;
         _loc3_.bold = true;
         m_textDay.textField.defaultTextFormat = _loc3_;
         this.m_mcItem.addOrUpdateIcon(BlessingWallControl.getInstance().getRewardByDay(param1));
         switch(param2)
         {
            case 0:
               this.m_mcHasGet.visible = false;
               this.m_btnGetReward.visible = true;
               this.m_btnGetReward.enabled = false;
               break;
            case 1:
               this.m_mcHasGet.visible = false;
               this.m_btnGetReward.visible = true;
               this.m_btnGetReward.enabled = true;
               break;
            case 2:
               this.m_mcHasGet.visible = true;
               this.m_btnGetReward.visible = false;
         }
      }
   }
}

