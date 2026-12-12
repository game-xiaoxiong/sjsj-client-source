package func.yecha.ui
{
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import net.protocol.adventure.Send;
   import ui.commonComponent.CommonWindow;
   import utils.easing.TweenUtil;
   
   public class YechaCityPanel extends CommonWindow
   {
      
      private var m_cityPointVec:Vector.<YechaCityPoint>;
      
      private var m_mask:MovieClip;
      
      private var m_lock:Boolean = false;
      
      public function YechaCityPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function resetMask(param1:Boolean) : void
      {
         if(m_mask)
         {
            this.m_mask.visible = param1;
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_cityPointVec = new Vector.<YechaCityPoint>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_cityPointVec.push(new YechaCityPoint(m_mainView["fla_mc" + _loc1_],this,_loc1_));
            _loc1_++;
         }
         m_mask = m_mainView["fla_mcMask"];
         m_mask.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YechaCity";
         mainViewClass = "YechaCity_MainView_mc";
         exclusiveType = 1;
         layer = 7;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         m_lock = false;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         Send.getAdventureList();
         if(m_lock == false)
         {
            m_lock = true;
            m_mainView.alpha = 0;
            TweenUtil.tweenTo(m_mainView,1,{"alpha":1});
            if(AdventureModel.getInstance().getDataById(129601).evaluate > 0)
            {
               return;
            }
            RoomControl.getInstance().requestAccessToOnePass(129601);
         }
      }
   }
}

