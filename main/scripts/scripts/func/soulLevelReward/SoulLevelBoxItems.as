package func.soulLevelReward
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.DisplayTool;
   
   public class SoulLevelBoxItems
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_itemTip:F_itemTip;
      
      private var m_btnGet:F_button;
      
      private var m_mcGot:MovieClip;
      
      public function SoulLevelBoxItems(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         this.initName();
         this.status = 0;
      }
      
      private function initName() : void
      {
         m_btnGet = new F_button(m_content["fla_btnGet"] as SimpleButton);
         DisplayTool.stopSimpleButton(m_btnGet.button);
         m_mcGot = m_content["fla_mcGot"] as MovieClip;
         m_itemTip = new F_itemTip(m_content);
         m_itemTip.tipContent = "";
      }
      
      public function set status(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               m_mcGot.visible = false;
               m_btnGet.visible = true;
               m_btnGet.enabled = false;
               DisplayTool.stopSimpleButton(m_btnGet.button);
               m_itemTip.tipContent = "等级不够";
               break;
            case 1:
               m_mcGot.visible = false;
               m_btnGet.visible = true;
               m_btnGet.enabled = true;
               DisplayTool.playMovieClip(m_btnGet.button);
               m_itemTip.tipContent = "点击领取";
               break;
            case 2:
               m_mcGot.visible = true;
               m_btnGet.visible = false;
               DisplayTool.stopSimpleButton(m_btnGet.button);
               m_itemTip.tipContent = "";
         }
      }
      
      public function addInit() : void
      {
         m_btnGet.addEventListener("click",onGetReward);
      }
      
      public function removeInit() : void
      {
         m_btnGet.removeEventListener("click",onGetReward);
         DisplayTool.stopSimpleButton(m_btnGet.button);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(CommonUtils.checkBagEnoughWithNum(1,0))
         {
            SoulLevelRewardModule.getInstance().startRotate(m_btnGet.button.localToGlobal(new Point(33,35)),m_index);
         }
      }
   }
}

