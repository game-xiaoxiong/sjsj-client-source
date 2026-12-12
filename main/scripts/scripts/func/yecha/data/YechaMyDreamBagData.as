package func.yecha.data
{
   import data.GameData;
   import func.yecha.YechaControl;
   import utils.DateManage;
   
   public class YechaMyDreamBagData
   {
      
      private var m_dreamBagNum:int;
      
      private var m_dreamTimeStamp:int;
      
      private var m_haveSendArr:Array;
      
      private var m_yechaDreamBagData:YechaDreamBagData;
      
      private var m_funcData:YechaData;
      
      public function YechaMyDreamBagData()
      {
         super();
         m_funcData = YechaControl.getInstance().funcData;
      }
      
      public function checkHaveGetBag() : Boolean
      {
         return m_dreamTimeStamp > DateManage.getInstance().getTodayTimeStamp(1,0,0) / 1000;
      }
      
      public function get haveSendArr() : Array
      {
         return m_haveSendArr;
      }
      
      public function set haveSendArr(param1:Array) : void
      {
         m_haveSendArr = param1;
      }
      
      public function get dreamTimeStamp() : int
      {
         return m_dreamTimeStamp;
      }
      
      public function set dreamTimeStamp(param1:int) : void
      {
         m_dreamTimeStamp = param1;
      }
      
      public function get dreamBagNum() : int
      {
         return m_dreamBagNum;
      }
      
      public function set dreamBagNum(param1:int) : void
      {
         m_dreamBagNum = param1;
      }
      
      public function get yechaDreamBagData() : YechaDreamBagData
      {
         return m_funcData.getDreamBagDataByPid(GameData.me.id);
      }
   }
}

