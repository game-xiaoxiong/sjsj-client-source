package func.mallActivity.tryFashion
{
   import cfg.constCFG;
   import control.mall.MallData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import ui.prompt.PromptControl;
   
   public class MallTryFashionControl
   {
      
      private static var g_instance:MallTryFashionControl;
      
      private var m_dicTryFashion:Dictionary = new Dictionary();
      
      private var m_tryFashionData:Vector.<MallData>;
      
      private var m_tryRecordData:Vector.<MallData>;
      
      private const m_tryRecordMaxSize:int = 9;
      
      public var m_tryRecordCurIndex:int;
      
      private var m_suitData:MallData;
      
      public function MallTryFashionControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("MallTryFashionControl是单例");
         }
         initData();
      }
      
      public static function getInstance() : MallTryFashionControl
      {
         if(g_instance == null)
         {
            g_instance = new MallTryFashionControl();
         }
         return g_instance;
      }
      
      public function set suit(param1:MallData) : void
      {
         m_suitData = param1;
      }
      
      public function get suit() : MallData
      {
         return m_suitData;
      }
      
      private function initData() : void
      {
         var _loc1_:int = 0;
         m_tryFashionData = new Vector.<MallData>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_tryFashionData.push(null);
            _loc1_++;
         }
         m_tryRecordData = new Vector.<MallData>();
      }
      
      public function initPanel(param1:MovieClip, param2:int = 0, param3:String = "mall") : void
      {
         if(m_dicTryFashion.hasOwnProperty(param3))
         {
            PromptControl.getInstance().debugText("已经初始化" + param3);
            return;
         }
         m_dicTryFashion[param3] = new MallTryFashionPanel(param1,param3);
      }
      
      private function getPanel(param1:String = "mall") : MallTryFashionPanel
      {
         if(m_dicTryFashion.hasOwnProperty(param1))
         {
            return m_dicTryFashion[param1];
         }
         return null;
      }
      
      public function getTryFashionDataByIndex(param1:int) : MallData
      {
         if(param1 > m_tryFashionData.length)
         {
            return null;
         }
         return m_tryFashionData[param1];
      }
      
      public function clearTryFashionDataByIndex(param1:int, param2:String = "mall") : void
      {
         if(!m_dicTryFashion.hasOwnProperty(param2))
         {
            PromptControl.getInstance().debugText("没这个面板");
         }
         if(param1 > m_tryFashionData.length)
         {
            return;
         }
         m_tryFashionData[param1] = null;
         m_dicTryFashion[param2].updateFashionPanel();
      }
      
      public function setTryFashionData(param1:MallData, param2:String = "mall") : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(param1 == null)
         {
            return;
         }
         if(!m_dicTryFashion.hasOwnProperty(param2))
         {
            PromptControl.getInstance().debugText("没这个面板");
         }
         var _loc4_:int = int(param1.prop.ItemKind2);
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            if(_loc4_ == constCFG.Suit_Id_Map[_loc3_])
            {
               break;
            }
            _loc3_++;
         }
         switch(_loc3_)
         {
            case 0:
               _loc5_ = int(GameData.me.suitHeadId);
               break;
            case 1:
               _loc5_ = int(GameData.me.suiteFace);
               break;
            case 2:
               _loc5_ = int(GameData.me.suitSoulId);
               break;
            case 3:
               _loc5_ = int(GameData.me.suiteTrousers);
               break;
            case 4:
               _loc5_ = int(GameData.me.suitBackId);
               break;
            case 5:
               _loc5_ = int(GameData.me.suitWeaponId);
               break;
            case 6:
               _loc5_ = int(GameData.me.suiteShoes);
               break;
            case 7:
               _loc5_ = int(GameData.me.suiteBackground);
         }
         if(_loc5_ == param1.prop.itemId)
         {
            m_tryFashionData[_loc3_] = null;
         }
         else
         {
            m_tryFashionData[_loc3_] = param1;
         }
         m_dicTryFashion[param2].updateFashionPanel();
      }
      
      public function getTryRecordByIndex(param1:int) : MallData
      {
         if(param1 < m_tryRecordData.length)
         {
            return m_tryRecordData[param1];
         }
         return null;
      }
      
      public function sizeOfTryRecord() : int
      {
         return m_tryRecordData.length;
      }
      
      public function pushTryRecordItem(param1:MallData, param2:String = "mall") : void
      {
         var _loc3_:int = 0;
         if(!m_dicTryFashion.hasOwnProperty(param2))
         {
            PromptControl.getInstance().debugText("没这个面板");
         }
         var _loc4_:int = int(m_tryRecordData.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            if(m_tryRecordData[_loc3_] == param1)
            {
               m_tryRecordCurIndex = _loc3_ + 1;
               m_dicTryFashion[param2].changeIndex();
               return;
            }
            _loc3_++;
         }
         if(_loc4_ < 9)
         {
            m_tryRecordData.push(param1);
         }
         else
         {
            m_tryRecordData[m_tryRecordCurIndex] = param1;
         }
         if(m_tryRecordCurIndex < 9)
         {
            m_tryRecordCurIndex = m_tryRecordCurIndex + 1;
         }
         else
         {
            m_tryRecordCurIndex = 0;
         }
         m_dicTryFashion[param2].changeIndex();
      }
      
      public function clearData(param1:String = "mall") : void
      {
         if(!m_dicTryFashion.hasOwnProperty(param1))
         {
            PromptControl.getInstance().debugText("没这个面板");
         }
         clearTryOnData();
         m_suitData = null;
         m_tryRecordData.length = 0;
         m_tryRecordCurIndex = 0;
         m_dicTryFashion[param1].changeIndex();
         m_dicTryFashion[param1].updateFashionPanel();
      }
      
      public function clearTryOnData() : void
      {
         var _loc1_:int = 0;
         m_tryFashionData.length = 0;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_tryFashionData.push(null);
            _loc1_++;
         }
      }
      
      public function setvisible(param1:Boolean, param2:String = "mall") : void
      {
         if(!m_dicTryFashion.hasOwnProperty(param2))
         {
            PromptControl.getInstance().debugText("没这个面板");
         }
         m_dicTryFashion[param2].visible = param1;
      }
   }
}

