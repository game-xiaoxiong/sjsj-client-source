package ui.room.PK2.loading
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.PlayerData;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class PK2LoadingPanel extends F_window implements ITween
   {
      
      private var m_PK2PlayerItemVec:Vector.<PK2LoadingPlayerItem>;
      
      private var m_playerDataArr:Array;
      
      private var m_percentArr:Array;
      
      private var m_curHideTime:int;
      
      public function PK2LoadingPanel()
      {
         super();
         super.initialize();
         hasMask = true;
         moveable = false;
         this.layer = 9;
         this.addResourceArr(["PK2Loading"]);
         m_playerDataArr = [];
         m_percentArr = [];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("PK2Loading_Loading_Mc") as MovieClip;
         m_PK2PlayerItemVec = new Vector.<PK2LoadingPlayerItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_PK2PlayerItemVec.push(new PK2LoadingPlayerItem(m_mainView["fla_mcPlayerItem" + (_loc1_ + 1)],_loc1_));
            _loc1_++;
         }
         this.initData();
         super.createChildren();
      }
      
      private function initData() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_PK2PlayerItemVec[_loc1_].setPlayer(m_playerDataArr[_loc1_]);
            m_PK2PlayerItemVec[_loc1_].setPercent(m_percentArr[_loc1_]);
            _loc1_++;
         }
      }
      
      public function setPlayer(param1:int, param2:PlayerData) : void
      {
         if(!this.m_loadCompleted)
         {
            m_playerDataArr[param1 - 1] = param2;
         }
         else
         {
            m_PK2PlayerItemVec[param1 - 1].setPlayer(param2);
         }
      }
      
      public function setPercent(param1:int, param2:int) : void
      {
         if(!this.m_loadCompleted)
         {
            m_percentArr[param1 - 1] = param2;
         }
         else
         {
            m_PK2PlayerItemVec[param1 - 1].setPercent(param2);
         }
      }
      
      override public function show() : void
      {
         this.alpha = 1;
         this.stopHide();
         super.show();
      }
      
      override public function hide() : void
      {
         this.startHide();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_curHideTime += param1;
         this.alpha = 1 - m_curHideTime / 500;
         if(m_curHideTime > 300)
         {
            this.stopHide();
            super.hide();
         }
      }
      
      private function startHide() : void
      {
         TweenControl.getInstance().addTween(this);
      }
      
      private function stopHide() : void
      {
         TweenControl.getInstance().removeTween(this);
         m_curHideTime = 0;
      }
      
      public function setPlayerArr(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(!this.m_loadCompleted)
         {
            m_playerDataArr = param1;
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < 4)
            {
               m_PK2PlayerItemVec[_loc2_].setPlayer(param1[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      public function setPercentByPid(param1:int, param2:int) : void
      {
         var _loc3_:PK2LoadingPlayerItem = this.getItemByPid(param1);
         if(_loc3_)
         {
            _loc3_.setPercent(param2);
         }
      }
      
      private function getItemByPid(param1:int) : PK2LoadingPlayerItem
      {
         for each(var _loc2_:PK2LoadingPlayerItem in this.m_PK2PlayerItemVec)
         {
            if(_loc2_.playerData && _loc2_.playerData.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

