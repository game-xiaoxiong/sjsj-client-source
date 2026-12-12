package func.orbment
{
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.newOrbment.NewOrbmentControl;
   import uiComponent.grid.F_gridSoulWithLevel;
   
   public class OrbmentSlotView
   {
      
      private var m_content:MovieClip;
      
      private var m_slotVec:Vector.<F_gridSoulWithLevel>;
      
      private var m_type:int;
      
      private var m_selectSlotId:int = -1;
      
      public function OrbmentSlotView(param1:MovieClip, param2:int = 0)
      {
         super();
         m_content = param1;
         m_type = param2;
         initName();
      }
      
      public function get selectSlotId() : int
      {
         if(m_selectSlotId == -1)
         {
            return GameData.me.slotID;
         }
         return m_selectSlotId;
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
         m_selectSlotId = _loc2_;
         switch(m_type)
         {
            case 0:
               OrbmentModule.getInstance().changeSlot(_loc2_);
               break;
            case 1:
               NewOrbmentControl.getInstance().changeSlot(_loc2_);
         }
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc1_:F_gridSoulWithLevel = null;
         var _loc4_:SoulSlotData = null;
         var _loc2_:int = 0;
         switch(m_type)
         {
            case 0:
               _loc3_ = OrbmentModule.getInstance().panelData.slotId;
               break;
            case 1:
               _loc3_ = NewOrbmentControl.getInstance().panelData.slotId;
               break;
            default:
               _loc3_ = int(GameData.g_id);
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_slotVec[_loc2_];
            _loc4_ = SoulModel.getInstance().getSoul(_loc2_ + 1);
            if(_loc4_ && _loc4_.ball)
            {
               _loc1_.enabled = true;
               _loc1_.update(_loc4_);
            }
            else
            {
               _loc1_.enabled = false;
               _loc1_.clear();
            }
            if(_loc2_ + 1 == _loc3_)
            {
               _loc1_.selected = true;
            }
            else
            {
               _loc1_.selected = false;
            }
            _loc2_++;
         }
      }
   }
}

