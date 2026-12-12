package func.orbment
{
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   
   public class OrbmentAstrolabeItem
   {
      
      public static const TYPE_HAS_STONE:int = 1;
      
      public static const TYPE_SLOT:int = 2;
      
      private var m_content:MovieClip;
      
      private var m_type:int;
      
      private var m_mcSlotVec:Vector.<OneSlotItem>;
      
      private var m_mcLinkVec:Vector.<MovieClip>;
      
      private var m_slotData:SoulSlotData;
      
      public function OrbmentAstrolabeItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_type = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         this.m_mcSlotVec = new Vector.<OneSlotItem>();
         _loc1_ = 1;
         while(_loc1_ < 8)
         {
            this.m_mcSlotVec.push(new OneSlotItem(m_content["fla_mcSlot" + _loc1_] as MovieClip,_loc1_,this.m_type));
            _loc1_++;
         }
         this.m_mcLinkVec = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ < 13)
         {
            this.m_mcLinkVec.push(m_content["fla_mcLink" + _loc1_] as MovieClip);
            this.m_mcLinkVec[_loc1_ - 1].stop();
            _loc1_++;
         }
      }
      
      public function refresh() : void
      {
         var _loc5_:int = 0;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc1_:SoulSlotXmlData = null;
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         this.m_slotData = SoulModel.getInstance().getSoul(OrbmentModule.getInstance().panelData.slotId);
         _loc5_ = 0;
         while(_loc5_ < 12)
         {
            this.m_mcLinkVec[_loc5_].visible = false;
            _loc5_++;
         }
         if(this.m_slotData)
         {
            _loc6_ = int(m_slotData.ball.itemId);
            if(this.m_slotData.ball.hasGetOrbmentInfo)
            {
               _loc7_ = this.m_slotData.ball.orbmentSlotList;
               _loc5_ = 1;
               while(_loc5_ < 8)
               {
                  if(_loc7_[_loc5_])
                  {
                     if(this.m_type == 2)
                     {
                        this.m_mcSlotVec[_loc5_ - 1].setData(_loc7_[_loc5_].level,0);
                     }
                     else
                     {
                        this.m_mcSlotVec[_loc5_ - 1].setData(_loc7_[_loc5_].level,_loc7_[_loc5_].item);
                     }
                  }
                  _loc5_++;
               }
            }
            else
            {
               _loc5_ = 1;
               while(_loc5_ < 8)
               {
                  this.m_mcSlotVec[_loc5_ - 1].setData(0,0);
                  _loc5_++;
               }
            }
            _loc1_ = GameData.g_soulKeyBox.getValue(_loc6_);
            _loc7_ = _loc1_.lineArr;
            if(_loc7_)
            {
               for each(_loc2_ in _loc7_)
               {
                  _loc3_ = _loc2_.lineArr;
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.length - 1)
                  {
                     _loc4_ = this.getLineIdBySlot(_loc3_[_loc5_] % 10,_loc3_[_loc5_ + 1] % 10);
                     if(_loc4_ != -1)
                     {
                        this.m_mcLinkVec[_loc4_ - 1].visible = true;
                        this.m_mcLinkVec[_loc4_ - 1].gotoAndStop(_loc2_.lineId);
                     }
                     _loc5_++;
                  }
               }
            }
         }
      }
      
      public function getLineIdBySlot(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         if(param1 > param2)
         {
            _loc3_ = param1;
            param1 = param2;
            param2 = _loc3_;
         }
         if(param1 == 1)
         {
            return param2 - 1;
         }
         if(param2 - param1 == 1)
         {
            return param1 + 5;
         }
         if(param2 - param1 == 5)
         {
            return 12;
         }
         return -1;
      }
   }
}

