package func.handBook.ui.soulHall
{
   import data.propData.PropBaseData;
   import func.handBook.HandBookModule;
   import net.protocol.handBook.Send;
   
   public class HandBookHallControl
   {
      
      private static var g_instance:HandBookHallControl;
      
      private var m_displayList:Array;
      
      private var m_tempDisplayList:Array;
      
      private var m_slot:int;
      
      private var m_otherName:String;
      
      private var m_otherSouls:Array;
      
      public function HandBookHallControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : HandBookHallControl
      {
         if(!g_instance)
         {
            g_instance = new HandBookHallControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_displayList = [0,0,0,0,0];
         m_tempDisplayList = [0,0,0,0,0];
      }
      
      public function set DisplayList(param1:Array) : void
      {
         var _loc2_:int = 0;
         m_displayList = param1;
         _loc2_ = 1;
         while(_loc2_ < 5)
         {
            m_tempDisplayList[_loc2_] = m_displayList[_loc2_];
            _loc2_++;
         }
      }
      
      public function get DisplayList() : Array
      {
         return m_displayList;
      }
      
      public function setShowSlotSoul(param1:int, param2:int) : void
      {
         m_displayList[param1] = param2;
      }
      
      public function getShowSlotSoulId(param1:int) : int
      {
         if(m_displayList[param1])
         {
            return m_displayList[param1];
         }
         return 0;
      }
      
      public function getTempShowSlotSoulId(param1:int) : int
      {
         if(m_tempDisplayList[param1])
         {
            return m_tempDisplayList[param1];
         }
         return 0;
      }
      
      public function getTempShowList() : Array
      {
         return m_tempDisplayList;
      }
      
      public function saveDisplayList(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = 1;
            while(_loc2_ < 5)
            {
               if(m_displayList[_loc2_] != m_tempDisplayList[_loc2_])
               {
                  Send.requestAddSoulToHallHandler(m_tempDisplayList[_loc2_],_loc2_);
                  m_displayList[_loc2_] = m_tempDisplayList[_loc2_];
               }
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 1;
            while(_loc2_ < 5)
            {
               m_tempDisplayList[_loc2_] = m_displayList[_loc2_];
               _loc2_++;
            }
         }
      }
      
      public function saveListSuccess() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            m_displayList[_loc1_] = m_tempDisplayList[_loc1_];
            _loc1_++;
         }
         HandBookModule.getInstance().refreshPanel(1);
      }
      
      public function checkSaveList() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            if(m_displayList[_loc1_] != m_tempDisplayList[_loc1_])
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function chooseShowSlot(param1:int) : void
      {
         m_slot = param1;
      }
      
      public function chooseSoul(param1:int) : Boolean
      {
         if(!checkSoul(param1))
         {
            m_tempDisplayList[m_slot] = param1;
            return true;
         }
         return false;
      }
      
      public function checkSoul(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ < 5)
         {
            if(m_tempDisplayList[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function resetOneSlot(param1:int) : void
      {
         m_tempDisplayList[param1] = 0;
         m_displayList[param1] = 0;
      }
      
      public function set otherName(param1:String) : void
      {
         m_otherName = param1;
         m_otherSouls = [null];
      }
      
      public function get otherName() : String
      {
         return m_otherName;
      }
      
      public function pushOtherSoul(param1:PropBaseData) : void
      {
         m_otherSouls.push(param1);
      }
      
      public function getOtherSoulByIndex(param1:int) : PropBaseData
      {
         return m_otherSouls[param1] as PropBaseData;
      }
      
      public function get otherDisplayList() : Array
      {
         return m_otherSouls;
      }
   }
}

