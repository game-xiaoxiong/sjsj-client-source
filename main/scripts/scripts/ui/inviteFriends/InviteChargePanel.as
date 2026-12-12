package ui.inviteFriends
{
   import flash.display.MovieClip;
   
   public class InviteChargePanel
   {
      
      public static const ITEM_NUM:int = 6;
      
      private var m_mainView:MovieClip;
      
      private var m_vecTask:Vector.<MyTaskItemPanel>;
      
      public function InviteChargePanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_vecTask = new Vector.<MyTaskItemPanel>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_vecTask.push(new MyTaskItemPanel(m_mainView["fla_mcReward" + (_loc1_ + 1)],2,_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Array = InviteFriendsControl.getInstance().chargeList;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_vecTask[_loc2_].update(_loc1_);
            _loc2_++;
         }
      }
   }
}

