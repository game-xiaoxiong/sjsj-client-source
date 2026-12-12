package soulSkill.base
{
   import control.data.DataSoulPalace;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.SoulPalaceEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_gridSoulWithLevel;
   
   public class SoulSlotView extends F_displayPlugin
   {
      
      public static var slotData:SoulSlotData;
      
      public static var selectSlotId:int = 1;
      
      private var m_frame:MovieClip;
      
      private var m_slotList:Vector.<F_gridSoulWithLevel>;
      
      private var m_curSlot:F_gridSoulWithLevel;
      
      public function SoulSlotView(param1:MovieClip)
      {
         super(param1);
         this.m_frame = param1;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_gridSoulWithLevel = null;
         var _loc3_:String = null;
         this.m_slotList = new Vector.<F_gridSoulWithLevel>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc3_ = "fla_mcSoulSlot" + _loc1_.toString();
            _loc2_ = new F_gridSoulWithLevel(this.m_frame[_loc3_]);
            _loc2_.m_slotId = _loc1_;
            _loc2_.addEventListener(MouseEvent.CLICK,this.onSlotClickHandler);
            this.m_slotList.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:F_gridSoulWithLevel = param1.currentTarget as F_gridSoulWithLevel;
         if(_loc2_.m_isEmpty == true)
         {
            return;
         }
         if(this.m_curSlot)
         {
            this.m_curSlot.selected = false;
         }
         this.m_curSlot = _loc2_;
         this.m_curSlot.selected = true;
         selectSlotId = this.m_curSlot.m_slotId;
         slotData = this.m_curSlot.getData();
         dispatchEvent(new Event(SoulPalaceEvent.SoulSlotChange));
      }
      
      public function openInit() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_gridSoulWithLevel = null;
         var _loc3_:SoulSlotData = null;
         var _loc4_:Boolean = true;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = this.m_slotList[_loc1_];
            _loc3_ = SoulModel.getInstance().getSoul(_loc1_ + 1);
            if(Boolean(_loc3_) && Boolean(_loc3_.ball))
            {
               _loc2_.enabled = true;
               _loc2_.update(_loc3_);
            }
            else
            {
               _loc2_.enabled = false;
               _loc2_.clear();
            }
            if(!_loc2_.m_isEmpty && _loc4_)
            {
               _loc4_ = false;
               _loc2_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            _loc1_++;
         }
         var _loc5_:int = int(DataSoulPalace.getInstance().currentSlotId);
         DataSoulPalace.getInstance().currentSlotId = 0;
         if(_loc5_ == 0)
         {
            _loc5_ = int(GameData.me.slotID);
         }
         _loc3_ = SoulModel.getInstance().getSoul(_loc5_);
         if(_loc3_)
         {
            _loc2_ = this.m_slotList[_loc5_ - 1];
            _loc2_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
   }
}

