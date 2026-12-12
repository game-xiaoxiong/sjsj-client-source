package func.barracks.ui
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.protocal.GodCampSend;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   import utils.DateManage;
   import utils.DisplayTool;
   
   public class BarracksMemberView extends BarracksBasePanel
   {
      
      private var m_myLevel:MovieClip;
      
      private var m_quitCamp:F_button;
      
      private var m_guideMEM:F_window;
      
      private var m_Reward:BarracksMemberReward;
      
      private var m_gainCoin:BarracksGainCoin;
      
      public function BarracksMemberView()
      {
         super();
      }
      
      override public function hide() : void
      {
         super.hide();
         DisplayTool.stopMovieClip(m_mainView);
      }
      
      override public function show() : void
      {
         super.show();
         if(m_inited)
         {
            updatePanel();
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_MainView_Member") as MovieClip;
         m_Reward = new BarracksMemberReward(m_mainView["fla_mcReward"] as MovieClip);
         m_gainCoin = new BarracksGainCoin(m_mainView["fla_mcGainCoin"] as MovieClip);
         m_quitCamp = new F_button(m_mainView["fla_btnQuit"] as SimpleButton);
         m_quitCamp.addEventListener("click",onQuitCamp);
         m_myLevel = m_mainView["fla_mcExpBar"] as MovieClip;
         m_myLevel.gotoAndStop(1);
         super.createChildren();
         m_memInfo.m_type = 2;
         m_inited = true;
         updatePanel();
      }
      
      private function onQuitCamp(param1:MouseEvent) : void
      {
         GodCampSend.requestQuitBarracks();
      }
      
      override protected function onGuide(param1:MouseEvent) : void
      {
         if(!m_guideMEM)
         {
            m_guideMEM = new F_window(Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_Guide_Member") as MovieClip);
            m_guideMEM.hasMask = true;
         }
         m_guideMEM.show();
      }
      
      override public function updatePanel() : void
      {
         if(!m_inited)
         {
            return;
         }
         super.updatePanel();
         m_myLevel.gotoAndStop(calculateFrame);
         m_gainCoin.getCoin = checkGetCoin();
         m_Reward.getBuff = checkGetBuff();
         m_quitCamp.enabled = checkQuit();
      }
      
      private function checkQuit() : Boolean
      {
         var _loc1_:int = m_control.quit_time_stamp / 86400;
         var _loc2_:int = DateManage.getInstance().getCheckedTime().time / 86400000;
         if(_loc2_ - _loc1_ < 1)
         {
            return false;
         }
         return true;
      }
      
      private function checkGetBuff() : Boolean
      {
         var _loc1_:int = int(m_control.myData.hashData[20]);
         var _loc2_:int = DateManage.getInstance().getCheckedTime().time / 1000;
         if(_loc2_ - _loc1_ >= 3600)
         {
            return true;
         }
         return false;
      }
      
      private function checkGetCoin() : Boolean
      {
         if(DataBackpackControl.getInstance().getCountBySubType(14023) > 0)
         {
            return false;
         }
         var _loc1_:int = m_control.myData.hashData[21] / 86400;
         var _loc2_:int = DateManage.getInstance().getCheckedTime().time / 86400000;
         if(_loc2_ - _loc1_ < 1)
         {
            return false;
         }
         return true;
      }
      
      private function calculateFrame() : int
      {
         var _loc1_:int = int(SoulModel.getInstance().getMaxLevel());
         if(_loc1_ > 50)
         {
            _loc1_ = 100;
         }
         else
         {
            _loc1_ += _loc1_;
         }
         return _loc1_;
      }
   }
}

