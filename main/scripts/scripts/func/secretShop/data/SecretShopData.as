package func.secretShop.data
{
   public class SecretShopData
   {
      
      public static const MAX_REFRESH_COUNT:int = 3;
      
      private var m_shopItemArr:Array;
      
      private var m_scrollNum:int;
      
      private var m_refreshCount:int;
      
      private var m_isOpen:Boolean = false;
      
      private var m_AM_Start_TimeStamp:Number;
      
      private var m_AM_End_TimeStamp:Number;
      
      private var m_PM_Start_TimeStamp:Number;
      
      private var m_PM_End_TimeStamp:Number;
      
      private var m_requestStamp:Vector.<Number> = new Vector.<Number>();
      
      private var m_isProtocal:Boolean = false;
      
      private var m_currentNeedCount:int;
      
      public function SecretShopData()
      {
         super();
         m_shopItemArr = [];
      }
      
      public function get requestStamp() : Vector.<Number>
      {
         return m_requestStamp;
      }
      
      public function get isProtocal() : Boolean
      {
         return m_isProtocal;
      }
      
      public function set isProtocal(param1:Boolean) : void
      {
         m_isProtocal = param1;
      }
      
      public function get shopItemArr() : Array
      {
         return m_shopItemArr;
      }
      
      public function set shopItemArr(param1:Array) : void
      {
         m_shopItemArr = param1;
      }
      
      public function get PM_End_TimeStamp() : Number
      {
         return m_PM_End_TimeStamp;
      }
      
      public function set PM_End_TimeStamp(param1:Number) : void
      {
         m_PM_End_TimeStamp = param1;
      }
      
      public function get PM_Start_TimeStamp() : Number
      {
         return m_PM_Start_TimeStamp;
      }
      
      public function set PM_Start_TimeStamp(param1:Number) : void
      {
         m_PM_Start_TimeStamp = param1;
      }
      
      public function get AM_End_TimeStamp() : Number
      {
         return m_AM_End_TimeStamp;
      }
      
      public function set AM_End_TimeStamp(param1:Number) : void
      {
         m_AM_End_TimeStamp = param1;
      }
      
      public function get AM_Start_TimeStamp() : Number
      {
         return m_AM_Start_TimeStamp;
      }
      
      public function set AM_Start_TimeStamp(param1:Number) : void
      {
         m_AM_Start_TimeStamp = param1;
      }
      
      public function get isOpen() : Boolean
      {
         return m_isOpen;
      }
      
      public function set isOpen(param1:Boolean) : void
      {
         m_isOpen = param1;
      }
      
      public function get staticNeedCount() : int
      {
         if(freshTime >= 20)
         {
            return 2147483647;
         }
         if(freshTime >= 5 && freshTime < 10)
         {
            return 5;
         }
         if(freshTime >= 10 && freshTime < 15)
         {
            return 6;
         }
         if(freshTime >= 15 && freshTime < 20)
         {
            return 7;
         }
         return freshTime + 1;
      }
      
      public function get currentNeedCount() : int
      {
         if(freshTime >= 20)
         {
            m_currentNeedCount = 2147483647;
         }
         else if(freshTime >= 5 && freshTime < 10)
         {
            m_currentNeedCount = 5;
         }
         else if(freshTime >= 10 && freshTime < 15)
         {
            m_currentNeedCount = 6;
         }
         else if(freshTime >= 15 && freshTime < 20)
         {
            m_currentNeedCount = 7;
         }
         else
         {
            m_currentNeedCount = freshTime + 1;
         }
         return m_currentNeedCount - scrollNum;
      }
      
      public function get freshTime() : int
      {
         return m_refreshCount;
      }
      
      public function set freshTime(param1:int) : void
      {
         m_refreshCount = param1;
      }
      
      public function get scrollNum() : int
      {
         return m_scrollNum;
      }
      
      public function set scrollNum(param1:int) : void
      {
         m_scrollNum = param1;
      }
   }
}

