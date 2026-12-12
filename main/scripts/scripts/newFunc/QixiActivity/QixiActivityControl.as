package newFunc.QixiActivity
{
   import data.GameData;
   import func.driveYearBeast.DriveYearBeastSend;
   
   public class QixiActivityControl
   {
      
      private static var m_instance:QixiActivityControl;
      
      public static var storyArr:Array = [300101,300111,300121,300131,300141,300151,300161,300171,300181,300191,300201,300211,300221,300231,300241];
      
      private var m_panel:QixiActivityPanel;
      
      public var firstSelect:int;
      
      public var secondSelect:int;
      
      public var selectId:int;
      
      public var avatarArr:Array;
      
      public var redLine:int;
      
      public var weaveArr:Array;
      
      public var cdTime:int;
      
      public var cdRet:int;
      
      public var lineArr:Array;
      
      public function QixiActivityControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : QixiActivityControl
      {
         if(!m_instance)
         {
            m_instance = new QixiActivityControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new QixiActivityPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         QixiActivitySend.requestRedLineData();
         DriveYearBeastSend.requestAllData();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function twoSelectPoint(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         if(param1 > param2)
         {
            _loc3_ = param1;
            param1 = param2;
            param2 = _loc3_;
         }
         switch(param1 - 1)
         {
            case 0:
               return param2 - param1;
            case 1:
               return param2 * param1 - (param2 - param1 - 1);
            case 2:
               return param2 * param1 - (param2 - param1) * 2;
            case 3:
               return param2 * param1 - ((param1 - 1) * (param2 - 3) + 1);
            case 4:
               return 15;
            default:
               return 0;
         }
      }
      
      public function getResNum(param1:int) : int
      {
         if(!weaveArr)
         {
            return 0;
         }
         if(weaveArr[param1])
         {
            return weaveArr[param1];
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
   }
}

