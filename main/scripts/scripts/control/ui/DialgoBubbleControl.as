package control.ui
{
   import animation.*;
   import control.*;
   import control.player.*;
   import flash.events.*;
   import flash.utils.*;
   import render.*;
   import ui.chat.*;
   
   public class DialgoBubbleControl extends EventDispatcher implements ITween
   {
      
      private static var m_dialgoControl:DialgoBubbleControl;
      
      private var m_bubbleDic:Dictionary;
      
      public function DialgoBubbleControl()
      {
         super();
      }
      
      public static function getInstance() : DialgoBubbleControl
      {
         if(!m_dialgoControl)
         {
            m_dialgoControl = new DialgoBubbleControl();
         }
         return m_dialgoControl;
      }
      
      public function addBubbleByRoleID(param1:int, param2:String, param3:int = 5000) : void
      {
         var _loc5_:IRenderItem = null;
         if(!this.m_bubbleDic)
         {
            this.m_bubbleDic = new Dictionary();
            TweenControl.getInstance().addTween(this);
         }
         var _loc4_:DialgoBubble = this.m_bubbleDic[param1] as DialgoBubble;
         if(!_loc4_)
         {
            if(param1 > 0)
            {
               _loc5_ = RolePlayerControl.getInstance().getPlayer(param1);
            }
            else
            {
               _loc5_ = RoleMonsterControl.getInstance().getMonster(param1);
            }
            if(!_loc5_)
            {
               return;
            }
            _loc4_ = new DialgoBubble(param1,param3);
            _loc4_.setDialgoParent(_loc5_);
            _loc4_.addEventListener("complete",this.dialgoBubbleComplete);
            this.m_bubbleDic[param1] = _loc4_;
         }
         _loc4_.dialgoText = param2;
      }
      
      private function dialgoBubbleComplete(param1:Event) : void
      {
         var _loc2_:DialgoBubble = param1.target as DialgoBubble;
         _loc2_.removeEventListener("complete",this.dialgoBubbleComplete);
         if(_loc2_.parent)
         {
            _loc2_.parent.removeChild(_loc2_);
         }
         _loc2_.destroy();
         this.m_bubbleDic[_loc2_.bubbleID] = null;
         delete this.m_bubbleDic[_loc2_.bubbleID];
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:DialgoBubble = null;
         for each(_loc2_ in this.m_bubbleDic)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function clear() : void
      {
         this.destroy();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         var _loc1_:DialgoBubble = null;
         TweenControl.getInstance().removeTween(this);
         for each(_loc1_ in this.m_bubbleDic)
         {
            _loc1_.removeEventListener("complete",this.dialgoBubbleComplete);
            if(_loc1_.parent)
            {
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc1_.destroy();
         }
         this.m_bubbleDic = new Dictionary();
         this.m_bubbleDic = null;
         m_dialgoControl = null;
      }
   }
}

