package func.lantern.floatItem
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   
   public class FloatItemControl implements ITween
   {
      
      private static var g_instance:FloatItemControl;
      
      private var m_floatItemList:Array;
      
      private var m_floatItemIndex:int;
      
      private var m_parent:DisplayObjectContainer;
      
      private var m_emptyCount:int;
      
      private var m_fullCount:int;
      
      public function FloatItemControl()
      {
         super();
      }
      
      public static function getInstance() : FloatItemControl
      {
         if(!g_instance)
         {
            g_instance = new FloatItemControl();
         }
         return g_instance;
      }
      
      private function initFloatItem() : void
      {
         var _loc1_:int = 0;
         var _loc2_:FloatItem = null;
         if(!m_parent)
         {
            return;
         }
         if(!m_floatItemList)
         {
            m_floatItemList = [];
            _loc1_ = 0;
            while(_loc1_ < 8)
            {
               _loc2_ = new FloatItem(m_parent,_loc1_);
               _loc2_.x = (_loc1_ + Math.random()) * 150 - 100;
               _loc2_.reset();
               m_floatItemList.push(_loc2_);
               _loc1_++;
            }
         }
      }
      
      public function resetListIndex() : void
      {
         var _loc2_:int = 0;
         var _loc3_:FloatItem = null;
         m_floatItemList.sortOn("y",16);
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_floatItemList.length)
         {
            _loc3_ = m_floatItemList[_loc2_];
            if(m_parent.contains(_loc3_.ridePet))
            {
               m_parent.setChildIndex(_loc3_.ridePet,_loc1_);
               _loc1_++;
            }
            _loc2_++;
         }
      }
      
      public function markIndex(param1:int) : void
      {
         m_floatItemIndex = param1;
      }
      
      public function changeItemStatus(param1:int) : void
      {
         for each(var _loc2_:FloatItem in m_floatItemList)
         {
            if(_loc2_.index == m_floatItemIndex)
            {
               _loc2_.changeStatus(param1);
            }
         }
      }
      
      public function goOnMoving() : void
      {
         for each(var _loc1_:FloatItem in m_floatItemList)
         {
            if(_loc1_.index == m_floatItemIndex)
            {
               _loc1_.goOnMoving();
            }
         }
      }
      
      public function initParent(param1:DisplayObjectContainer) : void
      {
         m_parent = new Sprite();
         param1.addChild(m_parent);
         initFloatItem();
         this.start();
      }
      
      public function start() : void
      {
         if(!m_parent)
         {
            return;
         }
         TweenControl.getInstance().addTween(this);
         for each(var _loc1_:FloatItem in m_floatItemList)
         {
            _loc1_.visible = true;
         }
         this.refresh(0);
      }
      
      public function stop() : void
      {
         if(!m_parent)
         {
            return;
         }
         TweenControl.getInstance().removeTween(this);
         for each(var _loc1_:FloatItem in m_floatItemList)
         {
            _loc1_.visible = false;
         }
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:FloatItem in m_floatItemList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function getItem() : int
      {
         var _loc1_:int = 0;
         if(m_emptyCount >= 4)
         {
            _loc1_ = 0;
         }
         else if(m_fullCount >= 4)
         {
            _loc1_ = 1;
         }
         else
         {
            _loc1_ = Math.random() * 2;
         }
         switch(_loc1_)
         {
            case 0:
               m_fullCount = m_fullCount + 1;
               break;
            case 1:
               m_emptyCount = m_emptyCount + 1;
         }
         return _loc1_;
      }
      
      public function removeItem(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               m_fullCount = m_fullCount - 1;
               break;
            case 1:
               m_emptyCount = m_emptyCount - 1;
         }
      }
   }
}

