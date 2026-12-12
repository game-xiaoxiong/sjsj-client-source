package func.barracks.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.protocal.GodCampSend;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class BarracksMemberReward
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGetBuff:F_button;
      
      public function BarracksMemberReward(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc2_:F_itemTip = null;
         _loc2_ = new F_itemTip(m_content["fla_mcReward2"]["fla_mcExpBuff"] as MovieClip);
         _loc2_.tipContent = "经验buf，持续1小时，1小时限领1次";
         _loc3_ = new F_absGrid(0,m_content["fla_mcReward3"]["fla_mcItem1"] as MovieClip);
         _loc1_ = GameData.g_propList.getProp(9);
         _loc3_.addOrUpdateIcon(_loc1_);
         _loc3_ = new F_absGrid(0,m_content["fla_mcReward3"]["fla_mcItem2"] as MovieClip);
         _loc1_ = GameData.g_propList.getProp(7);
         _loc3_.addOrUpdateIcon(_loc1_);
         _loc3_ = new F_absGrid(0,m_content["fla_mcReward4"]["fla_mcItem1"] as MovieClip);
         _loc1_ = GameData.g_propList.getProp(23);
         _loc3_.addOrUpdateIcon(_loc1_);
         m_btnGetBuff = new F_button(m_content["fla_mcReward2"]["fla_btnGet"] as SimpleButton);
         m_btnGetBuff.addEventListener("click",onGetBuff);
      }
      
      private function onGetBuff(param1:MouseEvent) : void
      {
         GodCampSend.requestMemberReward(1);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         GodCampSend.requestMemberReward(3);
      }
      
      public function set getBuff(param1:Boolean) : void
      {
         m_btnGetBuff.enabled = param1;
      }
   }
}

