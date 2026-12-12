package func.weddingSnow.ui
{
   import cfg.Global;
   import control.DelayManage;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.weddingSnow.WeddingSnowControl;
   import func.weddingSnow.protocal.WeddingFixShipSend;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonWindow;
   import utils.easing.TweenUtil;
   
   public class WeddingFixShipAnimationPanel extends CommonWindow
   {
      
      private var m_mcHoleVec:Vector.<CommonMouseZoom>;
      
      private var m_cursorChuizi:MovieClip;
      
      private var m_mcChuizi:MovieClip;
      
      public function WeddingFixShipAnimationPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcChuizi = m_mainView["fla_mcChuizi"];
         m_mcChuizi.visible = false;
         m_mcChuizi.gotoAndStop(1);
         m_cursorChuizi = Global.g_ResourcesManager.getResForDisObj("WeddingFixShip_Chuizi_Mc") as MovieClip;
         m_mcHoleVec = new Vector.<CommonMouseZoom>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_mcHoleVec.push(new CommonMouseZoom(m_mainView["fla_mcHole" + _loc1_],m_cursorChuizi,false));
            m_mcHoleVec[_loc1_ - 1].content.addEventListener("click",onHoleClick);
            _loc1_++;
         }
      }
      
      private function onHoleClick(param1:MouseEvent) : void
      {
         m_mcChuizi.visible = true;
         m_mcChuizi.gotoAndPlay(1);
         m_mcChuizi.addFrameScript(Math.floor(m_mcChuizi.totalFrames / 2),onDispearHole);
         m_mcChuizi.addFrameScript(m_mcChuizi.totalFrames - 1,onRequestFixShip);
      }
      
      private function onDispearHole() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_mcHoleVec.length)
         {
            TweenUtil.tweenTo(m_mcHoleVec[_loc1_].content,0.5,{"alpha":0});
            _loc1_++;
         }
      }
      
      private function onRequestFixShip() : void
      {
         m_mcChuizi.visible = false;
         m_mcChuizi.gotoAndStop(1);
         var _loc1_:int = WeddingSnowControl.getInstance().getItemCnt(18119);
         var _loc2_:int = Math.floor(_loc1_ / 5);
         WeddingSnowControl.getInstance().fixTime = _loc2_;
         WeddingFixShipSend.request_fix_ship_fix(_loc2_);
         DelayManage.getInstance().doDelay(500,this.hide);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingFixShip";
         mainViewClass = "WeddingFixShip_FixAnimation_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:int = 0;
         super.updateWhenShow();
         _loc1_ = 0;
         while(_loc1_ < m_mcHoleVec.length)
         {
            m_mcHoleVec[_loc1_].content.alpha = 1;
            _loc1_++;
         }
      }
   }
}

