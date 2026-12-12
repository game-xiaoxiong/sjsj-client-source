package func.hell.hellMission
{
   import control.load.ResetBitmap;
   import flash.display.SimpleButton;
   import func.hell.hellMap.HellMapControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class HellMissionMainView extends CommonWindow
   {
      
      private var m_playerVec:Vector.<HellMissionPlayer>;
      
      private var m_bmBackGround:ResetBitmap;
      
      private var m_btnPageUp:F_button;
      
      private var m_btnPageDown:F_button;
      
      private var m_page:int = -1;
      
      private var m_curCamp:int;
      
      public function HellMissionMainView()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "HellMissionRes";
         mainViewClass = "SJ_HellMission_MainView";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_playerVec = new Vector.<HellMissionPlayer>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_playerVec.push(new HellMissionPlayer(m_mainView["fla_mcBuilder" + _loc1_],this,_loc1_));
            _loc1_++;
         }
         m_bmBackGround = new ResetBitmap();
         m_mainView.addChildAt(m_bmBackGround,0);
         m_btnPageUp = new F_button(m_mainView["fla_btnPageUp"] as SimpleButton);
         m_btnPageDown = new F_button(m_mainView["fla_btnPageDown"] as SimpleButton);
         m_btnPageDown.visible = false;
         m_btnPageUp.visible = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         var _loc1_:int = HellMapControl.getInstance().funcData.camp;
         if(_loc1_ != m_curCamp)
         {
            m_curCamp = _loc1_;
            switch(_loc1_ - 2)
            {
               case 0:
                  m_bmBackGround.getBitmapDataByStr("SJ_HellMission_Background_Camp1");
                  break;
               default:
                  m_bmBackGround.getBitmapDataByStr("SJ_HellMission_Background_Camp2");
            }
         }
      }
      
      override protected function abs_addInit() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_playerVec.length)
         {
            m_playerVec[_loc1_].addRender();
            _loc1_++;
         }
      }
      
      override protected function abs_removeInit() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_playerVec.length)
         {
            m_playerVec[_loc1_].removeRender();
            _loc1_++;
         }
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc1_:int = 0;
         super.updateWhenMainDataChange();
         _loc1_ = 0;
         while(_loc1_ < m_playerVec.length)
         {
            m_playerVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override public function readyToUpdateWhenMainData(... rest) : void
      {
         super.readyToUpdateWhenMainData(rest);
      }
   }
}

