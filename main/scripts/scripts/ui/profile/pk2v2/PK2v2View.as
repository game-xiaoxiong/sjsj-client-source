package ui.profile.pk2v2
{
   import cfg.Global;
   import control.TweenControl;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import ui.profile.PKClock;
   import wx.core.UIComponent;
   
   public class PK2v2View extends UIComponent
   {
      
      public static const MODE_PK_LEFT:int = 2;
      
      public static const MODE_PK_RIGHT:int = 3;
      
      public static const POS_LEFT_BIG:int = 0;
      
      public static const POS_LEFT_SMALL:int = 1;
      
      public static const POS_RIGHT_BIG:int = 2;
      
      public static const POS_RIGHT_SMALL:int = 3;
      
      private var m_profileVec:Vector.<PK2v2Profile> = new Vector.<PK2v2Profile>();
      
      private var m_roleDataArr:Array = [];
      
      private var m_leftRoleData:IroleData;
      
      private var m_rightRoleData:IroleData;
      
      private var m_pkClock:PKClock;
      
      private var m_mode:int;
      
      public function PK2v2View()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         super.createChildren();
         m_profileVec.push(new PK2v2Profile(true,true));
         m_profileVec.push(new PK2v2Profile(true,false));
         m_profileVec.push(new PK2v2Profile(false,true));
         m_profileVec.push(new PK2v2Profile(false,false));
         m_profileVec[0].move(364,4);
         m_profileVec[2].move(644,4);
         m_profileVec[1].move(278,100);
         m_profileVec[3].move(734,100);
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            addElement(m_profileVec[_loc1_]);
            m_profileVec[_loc1_].setCompeteCount(0);
            _loc1_++;
         }
         m_pkClock = new PKClock(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteTimer_mc") as MovieClip);
         m_pkClock.self.x = 445;
         m_pkClock.self.y = 0;
         addElement(m_pkClock.self);
      }
      
      private function initRoleData() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_roleDataArr[_loc1_] = null;
            _loc1_++;
         }
      }
      
      private function updateByRoleData(param1:IroleData) : void
      {
         var _loc2_:int = getRolePos(param1);
         trace("updateByRoleData " + param1.name + "," + _loc2_);
         m_profileVec[_loc2_].update(param1);
      }
      
      public function getRolePos(param1:IroleData) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(m_roleDataArr[_loc3_] && m_roleDataArr[_loc3_].id == param1.id)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         if(param1.id == GameData.g_id)
         {
            switch(m_mode - 2)
            {
               case 0:
                  _loc2_ = 0;
                  break;
               case 1:
                  _loc2_ = 2;
            }
         }
         else if(param1.social == GameData.me.social)
         {
            switch(m_mode - 2)
            {
               case 0:
                  _loc2_ = 1;
                  break;
               case 1:
                  _loc2_ = 3;
            }
         }
         else
         {
            switch(m_mode - 2)
            {
               case 0:
                  if(m_roleDataArr[2])
                  {
                     _loc2_ = 3;
                  }
                  else
                  {
                     _loc2_ = 2;
                  }
                  break;
               case 1:
                  if(m_roleDataArr[0])
                  {
                     _loc2_ = 1;
                     break;
                  }
                  _loc2_ = 0;
            }
         }
         return _loc2_;
      }
      
      public function resetRolePos(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:IroleData = null;
         var _loc3_:int = 0;
         initRoleData();
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = param1[_loc4_] as IroleData;
            if(_loc2_)
            {
               _loc3_ = getRolePos(_loc2_);
               m_roleDataArr[_loc3_] = _loc2_;
               m_profileVec[_loc3_].update(firstTimeRoleData(_loc2_),true);
            }
            _loc4_++;
         }
         this.setCompeteCount(0,0);
      }
      
      private function firstTimeRoleData(param1:IroleData) : IroleData
      {
         var _loc2_:PlayerData = GameData.g_playerList.getPlayer(param1.id);
         if(_loc2_)
         {
            param1.name = _loc2_.name;
            param1.maxHP = _loc2_.maxHP;
            param1.HP = _loc2_.HP;
            param1.maxMP = _loc2_.maxMP;
            param1.MP = _loc2_.MP;
         }
         return param1;
      }
      
      public function update(param1:IroleData) : void
      {
         updateByRoleData(param1);
      }
      
      public function setMode(param1:int) : void
      {
         var _loc2_:int = 0;
         m_mode = param1;
         m_pkClock.visible = true;
         switch(m_mode - 2)
         {
            case 0:
               m_roleDataArr[0] = GameData.me;
               break;
            case 1:
               m_roleDataArr[2] = GameData.me;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_profileVec[_loc2_].setCompeteCountVisible(true);
            m_profileVec[_loc2_].setFlagVisible(true);
            _loc2_++;
         }
      }
      
      public function setCompeteCount(param1:int, param2:int) : void
      {
         switch(m_mode - 2)
         {
            case 0:
               m_profileVec[0].setCompeteCount(param1);
               m_profileVec[1].setCompeteCount(param1);
               m_profileVec[2].setCompeteCount(param2);
               m_profileVec[3].setCompeteCount(param2);
               break;
            case 1:
               m_profileVec[0].setCompeteCount(param2);
               m_profileVec[1].setCompeteCount(param2);
               m_profileVec[2].setCompeteCount(param1);
               m_profileVec[3].setCompeteCount(param1);
         }
      }
      
      private function showPKClock() : void
      {
         this.m_pkClock.visible = true;
      }
      
      private function hidePKClock() : void
      {
         this.m_pkClock.visible = false;
      }
      
      public function startCountDown(param1:int) : void
      {
         this.m_pkClock.startCountDown(param1);
      }
      
      public function stopCountDown() : void
      {
         this.m_pkClock.stopCountDown();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         super.visible = param1;
         if(!param1)
         {
            _loc2_ = 0;
            while(_loc2_ < 4)
            {
               m_profileVec[_loc2_].resetOrbmentInfo();
               TweenControl.getInstance().removeTween(m_profileVec[_loc2_]);
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < 4)
            {
               TweenControl.getInstance().addTween(m_profileVec[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      public function setWinCount(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         for(var _loc4_:String in param1)
         {
            _loc3_ = int(_loc4_);
            if(_loc3_ == GameData.me.social)
            {
               _loc2_ = int(param1[_loc3_]);
            }
            else
            {
               _loc5_ = int(param1[_loc3_]);
            }
         }
         setCompeteCount(_loc2_,_loc5_);
      }
   }
}

