package func.nation
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class UnitedNationsLevelUp extends F_window
   {
      
      private const LEVEL_NAMES:Array = ["仇恨","敌对","冷淡","中立","友好","尊敬","崇敬","崇拜"];
      
      private var m_mcFlag:MovieClip;
      
      private var m_btnOK:SimpleButton;
      
      private var m_txtNation:F_label;
      
      private var m_txtLevel:F_label;
      
      private var m_txtMaster:F_label;
      
      public function UnitedNationsLevelUp()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         m_resourceList = ["UnitedNationsRes"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         this.refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_UnitedNations_LevelUp") as MovieClip;
         m_mcFlag = m_mainView["fla_mcFlag"] as MovieClip;
         m_mcFlag.stop();
         m_txtNation = new F_label(m_mainView["fla_txtNation"] as TextField);
         m_txtLevel = new F_label(m_mainView["fla_txtLevel"] as TextField);
         m_txtMaster = new F_label(m_mainView["fla_txtMaster"] as TextField);
         m_btnOK = m_mainView["fla_btnOK"] as SimpleButton;
         m_btnOK.addEventListener("click",onOK);
         super.createChildren();
         this.refresh();
      }
      
      private function onOK(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      private function refresh() : void
      {
         var _loc2_:int = int(UnitedNationsModule.getInstance().priData[1]);
         var _loc1_:int = int(UnitedNationsModule.getInstance().repLevel["level"]);
         m_mcFlag.gotoAndStop(_loc2_);
         m_txtLevel.text = LEVEL_NAMES[_loc1_ - 1];
         switch(_loc2_ - 1)
         {
            case 0:
               m_txtNation.text = "魏国";
               m_txtMaster.text = "曹操";
               break;
            case 1:
               m_txtNation.text = "蜀国";
               m_txtMaster.text = "刘备";
               break;
            case 2:
               m_txtNation.text = "吴国";
               m_txtMaster.text = "孙权";
               break;
            case 3:
               m_txtNation.text = "群雄";
               m_txtMaster.text = "袁绍";
         }
      }
   }
}

