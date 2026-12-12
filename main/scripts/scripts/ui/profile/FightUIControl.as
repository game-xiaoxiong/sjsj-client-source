package ui.profile
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.room.PK2Control;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import uiComponent.ProgressBar.F_OthersSoulHpBar;
   
   public class FightUIControl
   {
      
      private static var g_instance:FightUIControl;
      
      private var m_parent:Sprite;
      
      private var m_pk3v3List:Vector.<F_OthersSoulHpBar>;
      
      public function FightUIControl()
      {
         super();
      }
      
      public static function getInstance() : FightUIControl
      {
         if(!g_instance)
         {
            g_instance = new FightUIControl();
         }
         return g_instance;
      }
      
      public function resetParent(param1:Sprite) : void
      {
         m_parent = param1;
      }
      
      public function setProfileVisible(param1:Boolean) : void
      {
         if(!m_parent)
         {
            return;
         }
         this.resetPK3v3List(false);
         if(param1 && !staticCFG.isHideScene())
         {
            switch(int(staticCFG.currentFightArea) - 12)
            {
               case 0:
                  this.resetPK3v3List(true);
            }
         }
      }
      
      private function initPK3v3List() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_OthersSoulHpBar = null;
         if(!m_pk3v3List)
         {
            m_pk3v3List = new Vector.<F_OthersSoulHpBar>();
            _loc2_ = 0;
            while(_loc2_ < 6)
            {
               _loc1_ = new F_OthersSoulHpBar(Global.g_ResourcesManager.getResForDisObj("SJ_PK3v3_PlayerInfo_Mc") as MovieClip);
               if(_loc2_ < 3)
               {
                  _loc1_.x = 174 + _loc2_ * 80;
               }
               else
               {
                  _loc1_.x = 760 - (_loc2_ - 3) * 80;
               }
               _loc1_.y = 64;
               m_parent.addChild(_loc1_);
               m_pk3v3List.push(_loc1_);
               _loc2_++;
            }
         }
      }
      
      private function resetPK3v3List(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         if(!param1)
         {
            for each(var _loc2_:F_OthersSoulHpBar in m_pk3v3List)
            {
               _loc2_.playerId = 0;
            }
            return;
         }
         if(!m_pk3v3List)
         {
            initPK3v3List();
         }
         var _loc3_:Array = PK2Control.getInstance().playerList;
         if(!_loc3_)
         {
            _loc3_ = [];
         }
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            m_pk3v3List[_loc4_].playerData = _loc3_[_loc4_];
            _loc4_++;
         }
      }
   }
}

