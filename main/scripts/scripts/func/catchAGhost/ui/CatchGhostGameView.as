package func.catchAGhost.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class CatchGhostGameView extends CommonSubUI
   {
      
      private var m_avatartGotVec:Vector.<AvatarGotUI>;
      
      private var m_ghostCardVec:Vector.<GhostCardUI>;
      
      private var m_funcData:CatchAGhostData;
      
      private var m_txtLeftStep:TextField;
      
      private var m_btnRule:SimpleButton;
      
      private var m_mcBg:MovieClip;
      
      private var m_btnBuyStep:SimpleButton;
      
      public function CatchGhostGameView(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super(param1,param2,param3);
         m_funcData = CatchAGhostControl.getInstance().funcData;
         m_mcBg = m_content["fla_bgArea"];
         m_mcBg.stop();
         m_avatartGotVec = new Vector.<AvatarGotUI>();
         m_ghostCardVec = new Vector.<GhostCardUI>();
         m_txtLeftStep = m_content["fla_txtLeftStep"];
         m_btnRule = m_content["fla_btnRule"];
         m_btnRule.addEventListener("click",onOpenRule);
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            m_avatartGotVec.push(new AvatarGotUI(m_content["fla_mcGot" + _loc4_],m_parentPanel,_loc4_));
            _loc4_++;
         }
         _loc5_ = 1;
         while(_loc5_ <= 25)
         {
            m_ghostCardVec.push(new GhostCardUI(m_content["fla_mcCard" + _loc5_],m_parentPanel,_loc5_));
            _loc5_++;
         }
         m_btnBuyStep = m_content["fla_btnAddStep"] as SimpleButton;
         m_btnBuyStep.addEventListener("click",onBuyStep);
      }
      
      private function onBuyStep(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().requestBuyStep();
      }
      
      private function onOpenRule(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().openRuleDialog();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_mcBg.gotoAndStop(m_funcData.curArea);
         updateAvatarsGot();
         updateCards();
         m_txtLeftStep.text = m_funcData.leftStep.toString();
      }
      
      private function updateCards() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_ghostCardVec.length)
         {
            m_ghostCardVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function updateAvatarsGot() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_avatartGotVec.length)
         {
            m_avatartGotVec[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

