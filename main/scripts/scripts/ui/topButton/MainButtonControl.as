package ui.topButton
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import func.WaterComeBack.WaterComeBackControl;
   
   public class MainButtonControl
   {
      
      public static const BUTTON_HUNTERSOUL:int = 0;
      
      public static const BUTTON_CATCHSOUL:int = 1;
      
      public static const BUTTON_ADVENTURE:int = 2;
      
      public static const BUTTON_NATION:int = 3;
      
      public static const BUTTON_TOWER:int = 4;
      
      public static const BUTTON_PK:int = 5;
      
      public static const BUTTON_COUNT:int = 6;
      
      private static var g_instance:MainButtonControl;
      
      private var m_buttonArr:Array;
      
      private var m_notOpenArr:Array;
      
      private var m_quesArr:Array;
      
      private var m_nameArr:Array;
      
      private var m_visibleArr:Array;
      
      public function MainButtonControl()
      {
         super();
         if(g_instance)
         {
            throw Error("MainButtonControl是单例");
         }
         init();
      }
      
      public static function getInstance() : MainButtonControl
      {
         if(!g_instance)
         {
            g_instance = new MainButtonControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_buttonArr = [];
         m_notOpenArr = [];
         m_nameArr = [];
         m_visibleArr = [];
         m_quesArr = [];
      }
      
      public function pushButton(param1:int, param2:DisplayObjectContainer) : void
      {
         var _loc3_:int = 0;
         m_buttonArr[param1] = param2["fla_btnButton"];
         m_notOpenArr[param1] = param2["fla_mcNotOpen"];
         m_nameArr[param1] = param2["fla_mcButtonName"];
         m_quesArr[param1] = param2["fla_mcQues"];
         if(m_quesArr[param1])
         {
            WaterComeBackControl.getInstance().pushQuesTip(param1,m_quesArr[param1]);
         }
         if(m_visibleArr[param1] != null)
         {
            _loc3_ = int(m_visibleArr[param1]);
            (m_buttonArr[param1] as SimpleButton).mouseEnabled = _loc3_ == 0;
            m_notOpenArr[param1].visible = _loc3_ >= 1;
            (m_nameArr[param1] as Sprite).visible = _loc3_ == 0;
            if(m_quesArr[param1])
            {
               WaterComeBackControl.getInstance().setDispVisible(param1,_loc3_ == 0);
            }
         }
         else
         {
            m_notOpenArr[param1].visible = false;
            if(m_quesArr[param1])
            {
               WaterComeBackControl.getInstance().setDispVisible(param1,true);
            }
         }
      }
      
      public function setButtonEnabled(param1:int, param2:int) : void
      {
         if(m_buttonArr[param1] && m_notOpenArr[param1])
         {
            (m_buttonArr[param1] as SimpleButton).mouseEnabled = param2 == 0;
            m_notOpenArr[param1].visible = param2 >= 1;
            (m_nameArr[param1] as Sprite).visible = param2 == 0;
            if(m_quesArr[param1])
            {
               WaterComeBackControl.getInstance().setDispVisible(param1,param2 == 0);
            }
         }
         else
         {
            m_visibleArr[param1] = param2;
         }
      }
      
      public function getButton(param1:int) : DisplayObject
      {
         return m_buttonArr[param1];
      }
   }
}

