package func.barracks.godCamp
{
   import func.barracks.data.GodCampIconConfigDataItem;
   
   public class GodCampIconData
   {
      
      private var m_buyedArr:Array;
      
      private var m_currentIndexArr:Array;
      
      private var m_selectedIconType:int = 1;
      
      public function GodCampIconData()
      {
         super();
         m_currentIndexArr = [0,0,0,0,0];
         m_buyedArr = [];
      }
      
      public function get selectedIconType() : int
      {
         return m_selectedIconType;
      }
      
      public function set selectedIconType(param1:int) : void
      {
         m_selectedIconType = param1;
      }
      
      public function get currentIndexArr() : Array
      {
         return m_currentIndexArr;
      }
      
      public function set currentIndexArr(param1:Array) : void
      {
         m_currentIndexArr = param1;
      }
      
      public function get buyedArr() : Array
      {
         return m_buyedArr;
      }
      
      public function set buyedArr(param1:Array) : void
      {
         m_buyedArr = param1;
      }
      
      public function checkCanUse(param1:GodCampIconConfigDataItem) : int
      {
         if(param1 == null)
         {
            return 1;
         }
         if(param1.isFree)
         {
            return 0;
         }
         if(m_buyedArr.indexOf(param1.id) != -1)
         {
            return 0;
         }
         return 2;
      }
   }
}

