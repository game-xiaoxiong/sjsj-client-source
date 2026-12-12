package ui.commonComponent
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class CommonCheckBoxGroup extends EventDispatcher
   {
      
      public static const TYPE_SINGLE:int = 0;
      
      public static const TYPE_MULTIPLE:int = 1;
      
      private var m_checkBoxVec:Vector.<CommonCheckBox>;
      
      private var m_groupType:int;
      
      public function CommonCheckBoxGroup()
      {
         super();
         m_checkBoxVec = new Vector.<CommonCheckBox>();
      }
      
      public function get groupType() : int
      {
         return m_groupType;
      }
      
      public function set groupType(param1:int) : void
      {
         m_groupType = param1;
      }
      
      public function pushCheckBox(param1:CommonCheckBox) : void
      {
         m_checkBoxVec.push(param1);
         param1.addEventListener("click",onCheckBoxClick);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         if(m_groupType == 0)
         {
            for each(var _loc2_:CommonCheckBox in m_checkBoxVec)
            {
               if(_loc2_ != param1.currentTarget)
               {
                  _loc2_.unSelect();
               }
            }
         }
         dispatchEvent(new Event("change"));
      }
      
      public function getSelectedCheckBoxIndex() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:CommonCheckBox = null;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < m_checkBoxVec.length)
         {
            _loc3_ = m_checkBoxVec[_loc2_];
            if(_loc3_.isSelected)
            {
               _loc1_.push(_loc2_);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function selectIndex(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_groupType == 0)
         {
            _loc2_ = 0;
            while(_loc2_ < m_checkBoxVec.length)
            {
               m_checkBoxVec[_loc2_].unSelect();
               _loc2_++;
            }
         }
         m_checkBoxVec[param1].select();
      }
   }
}

