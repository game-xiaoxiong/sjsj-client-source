package control.translateAttrCommon
{
   import control.data.DataBackpackControl;
   import control.translateAttr.TranslateAttrSend;
   import data.GameData;
   import data.propData.PropBaseData;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class TranslateAttrComonControl
   {
      
      public static const BALL_LEVEL:int = 1;
      
      public static const BALL_ORBMENT:int = 2;
      
      public static const BALL_LIBERATE:int = 3;
      
      public static const CURRENT_SOULID:int = 10068;
      
      private static var g_instance:TranslateAttrComonControl;
      
      public static const BALL_ITEM_ID:Array = [18110,18111,18112];
      
      private var m_currentBall:int;
      
      public var m_currentItemId:int;
      
      private var m_panel:TranslateAttrCommonPanel;
      
      private var m_ballId:int;
      
      private var m_soulId:int;
      
      public function TranslateAttrComonControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : TranslateAttrComonControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new TranslateAttrComonControl();
         return g_instance;
      }
      
      public function checkTranslateBallEnough(param1:int) : Boolean
      {
         if(DataBackpackControl.getInstance().getCountBySubType(param1) > 0)
         {
            return true;
         }
         return false;
      }
      
      public function getNeedProp() : PropBaseData
      {
         return GameData.g_propList.getProp(TranslateAttrComonControl.getInstance().currentSoulId);
      }
      
      public function requestTranslate(param1:int, param2:int, param3:int) : void
      {
         TranslateAttrSend.request_soulCommon_transfer(param1,param2,param3);
      }
      
      public function get currentBall() : int
      {
         return m_currentBall;
      }
      
      public function set currentBall(param1:int) : void
      {
         m_currentBall = param1;
      }
      
      public function get currentBallId() : int
      {
         return m_ballId;
      }
      
      public function set currentBallId(param1:int) : void
      {
         m_ballId = param1;
      }
      
      public function get currentSoulId() : int
      {
         return m_soulId;
      }
      
      public function set currentSoulId(param1:int) : void
      {
         m_soulId = param1;
      }
      
      public function openPanel(param1:int, param2:int = 1) : void
      {
         var _loc3_:PropBaseData = null;
         if(!checkTranslateBallEnough(param1))
         {
            _loc3_ = GameData.g_propList.getProp(param1);
            PromptControl.getInstance().autoDestroyText(StringUtil.format("请检查背包里是否有{0}",_loc3_.name));
            return;
         }
         m_ballId = param1;
         m_currentBall = param2;
         if(m_panel == null)
         {
            m_panel = new TranslateAttrCommonPanel();
         }
         m_panel.show();
      }
      
      public function closePanel() : void
      {
         m_panel.hide();
      }
   }
}

