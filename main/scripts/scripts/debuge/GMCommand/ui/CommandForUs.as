package debuge.GMCommand.ui
{
   import debuge.GMCommand.Control.CommandModule;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import utils.DisplayObjectUtils;
   
   public class CommandForUs extends CommonWindow
   {
      
      private static const BtnNumber:int = 12;
      
      private var m_clientBtnVec:Vector.<ClientBtn> = new Vector.<ClientBtn>();
      
      private var m_ownerBtnVec:Vector.<OwnerBtn> = new Vector.<OwnerBtn>();
      
      private var m_mcMovie:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_owner:int = 2;
      
      public function CommandForUs()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_ownerBtnVec.push(new OwnerBtn(m_mainView["fla_owner" + _loc2_],this,_loc2_));
            _loc2_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            m_clientBtnVec.push(new ClientBtn(m_mainView["fla_btn" + _loc1_]));
            _loc1_++;
         }
         m_mcMovie = m_mainView["fla_mcMovie"];
         DisplayObjectUtils.stopMovieClip(m_mcMovie);
         m_mcMovie.visible = false;
         m_mcMovie.mouseChildren = false;
         m_mcMovie.mouseEnabled = false;
         m_mcBg = m_mainView["fla_mcBg"];
         (m_mainView["fla_btnClose"] as MovieClip).buttonMode = true;
         (m_mainView["fla_btnClose"] as MovieClip).addEventListener("click",onCloseClick);
      }
      
      private function hideClientBtn() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_clientBtnVec.length)
         {
            if(m_clientBtnVec[_loc1_].enable)
            {
               m_clientBtnVec[_loc1_].visible = false;
            }
            _loc1_++;
         }
      }
      
      private function showClientBtn() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_clientBtnVec.length)
         {
            if(m_clientBtnVec[_loc1_].enable)
            {
               m_clientBtnVec[_loc1_].visible = true;
            }
            _loc1_++;
         }
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         if(m_mcMovie.currentFrame == m_mcMovie.totalFrames)
         {
            m_mcMovie.removeEventListener("enterFrame",onEnterFrame);
            m_mcMovie.visible = false;
            DisplayObjectUtils.stopMovieClip(m_mcMovie);
            m_mcBg.visible = true;
            showClientBtn();
            updateByOwner(m_owner);
         }
      }
      
      public function set commandOwner(param1:int) : void
      {
         m_owner = param1;
      }
      
      public function startMovie(param1:int) : void
      {
         m_mcBg.visible = false;
         m_owner = param1;
         m_mcMovie.addEventListener("enterFrame",onEnterFrame);
         m_mcMovie.visible = true;
         DisplayObjectUtils.playMovieClip(m_mcMovie);
         hideClientBtn();
      }
      
      protected function onCloseClick(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "CommandPanel";
         mainViewClass = "CommandPanel_ClientPanel";
         hasMask = true;
         moveable = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateByOwner(m_owner);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      public function updateByOwner(param1:int) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc3_:Array = CommandModule.getInstance().getOwnerArr(param1);
         var _loc2_:int = 0;
         for each(_loc4_ in _loc3_)
         {
            m_clientBtnVec[_loc2_].setTxt(_loc4_.btnName);
            m_clientBtnVec[_loc2_].setCallback(_loc4_.callback);
            m_clientBtnVec[_loc2_].visible = true;
            m_clientBtnVec[_loc2_].enable = true;
            _loc2_++;
         }
         _loc5_ = int(_loc3_.length);
         while(_loc5_ < 12)
         {
            m_clientBtnVec[_loc5_].visible = false;
            m_clientBtnVec[_loc2_].enable = false;
            _loc5_++;
         }
      }
   }
}

