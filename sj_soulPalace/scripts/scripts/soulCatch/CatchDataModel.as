package soulCatch
{
   import data.CatchSoulData;
   import data.soul.CatchData;
   import event.SoulPalaceEvent;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import net.LearnSkillSend;
   
   public class CatchDataModel
   {
      
      private static var m_instance:CatchDataModel;
      
      private var m_xjl:int;
      
      private var m_res:int;
      
      private var m_crate:int;
      
      private var m_itemIndex:int;
      
      private var m_count:int;
      
      private var m_jindingCount:int;
      
      private var m_currSoul:CatchData;
      
      public function CatchDataModel()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : CatchDataModel
      {
         if(!m_instance)
         {
            m_instance = new CatchDataModel();
         }
         return m_instance;
      }
      
      public function getList() : Vector.<CatchData>
      {
         return CatchSoulData.getInstance().getList();
      }
      
      public function getxjl() : int
      {
         return this.m_xjl;
      }
      
      public function getres() : int
      {
         return this.m_res;
      }
      
      public function getcrate() : int
      {
         return this.m_crate;
      }
      
      public function get itemIndex() : int
      {
         return this.m_itemIndex;
      }
      
      public function set leftCount(param1:*) : void
      {
         this.m_count = 10 - param1;
      }
      
      public function get leftCount() : int
      {
         return this.m_count;
      }
      
      public function set jindingLeftCount(param1:*) : void
      {
         this.m_jindingCount = 10 - param1;
      }
      
      public function get jindingLeftCount() : int
      {
         return this.m_jindingCount;
      }
      
      public function reqUpdateCatchList() : void
      {
         LearnSkillSend.sendGetSoulList();
      }
      
      public function changeCatchList(param1:int, param2:Dictionary) : void
      {
         var _loc3_:String = null;
         var _loc4_:CatchData = null;
         var _loc5_:Vector.<CatchData> = this.getList();
         this.m_xjl = param1;
         for(_loc3_ in param2)
         {
            for each(_loc4_ in _loc5_)
            {
               if(_loc4_.itemId == int(_loc3_))
               {
                  _loc4_.evaluation = param2[_loc3_];
               }
            }
         }
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.SoulSmallSlotUpdate));
      }
      
      public function catchResult(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         this.m_res = param1;
         this.m_crate = param2;
         this.m_itemIndex = param3;
         this.leftCount = param4;
         this.jindingLeftCount = param5;
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.CatchResult));
      }
      
      public function updateCRate(param1:int) : void
      {
         this.m_crate = param1;
         CatchControl.getInstance().dispatchEvent(new Event(SoulPalaceEvent.UpdateRate));
      }
      
      public function getCatchDataBySoulId(param1:int) : CatchData
      {
         return CatchSoulData.getInstance().getCatchDataBySoulId(param1);
      }
   }
}

