package ui.newSoulSkill
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_gridSoulWithLevel;
   
   public class SoulSkillSlotView
   {
      
      private var m_content:MovieClip;
      
      private var m_slotVec:Vector.<F_gridSoulWithLevel>;
      
      private var m_callBack:Function;
      
      public function SoulSkillSlotView(param1:MovieClip, param2:Function)
      {
         super();
         m_content = param1;
         m_callBack = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_gridSoulWithLevel = null;
         var _loc3_:String = null;
         m_slotVec = new Vector.<F_gridSoulWithLevel>();
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = "fla_mcSoulSlot" + _loc2_;
            _loc1_ = new F_gridSoulWithLevel(m_content[_loc3_]);
            _loc1_.m_slotId = _loc2_;
            _loc1_.addEventListener("click",onSlotClickHandler);
            m_slotVec.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:F_gridSoulWithLevel = param1.currentTarget as F_gridSoulWithLevel;
         if(_loc3_.m_isEmpty == true)
         {
            return;
         }
         var _loc2_:int = int(_loc3_.m_slotId);
         if(m_callBack != null)
         {
            m_callBack(_loc2_);
         }
      }
      
      public function update(param1:int) : void
      {
         var _loc2_:F_gridSoulWithLevel = null;
         var _loc4_:SoulSlotData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = m_slotVec[_loc3_];
            _loc4_ = SoulModel.getInstance().getSoul(_loc3_ + 1);
            if(_loc4_ && _loc4_.ball)
            {
               _loc2_.enabled = true;
               _loc2_.update(_loc4_);
            }
            else
            {
               _loc2_.enabled = false;
               _loc2_.clear();
            }
            if(_loc3_ + 1 == param1)
            {
               _loc2_.selected = true;
            }
            else
            {
               _loc2_.selected = false;
            }
            _loc3_++;
         }
      }
   }
}

