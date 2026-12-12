package func.nation
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.nation.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class UnitedNationsChoose extends F_window
   {
      
      public static var open_type:int = 1;
      
      private const NATION_NAMES:Array = ["Wei","Shu","Wu","Qun"];
      
      private var m_mcItems:Vector.<MovieClip>;
      
      private var m_checkBoxGroup:F_checkBoxGroup;
      
      private var m_btnRandom:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_btnCommit:F_button;
      
      private var m_mcCondition:MovieClip;
      
      private var m_txtDescribe:F_label;
      
      private var m_mcLevel:MovieClip;
      
      private var m_txtNumber:F_label;
      
      public function UnitedNationsChoose()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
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
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_UnitedNations_Join") as MovieClip;
         m_checkBoxGroup = new F_checkBoxGroup();
         m_mcItems = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_mainView["fla_mcSelectIcon_" + NATION_NAMES[_loc2_]] as MovieClip;
            m_checkBoxGroup.pushCheckBoxMc(_loc1_);
            m_mcItems.push(_loc1_);
            m_checkBoxGroup.unSelectItem(_loc2_ + 1);
            _loc2_++;
         }
         m_checkBoxGroup.addEventListener("click",onChangeDescribe);
         m_checkBoxGroup.selectLimit = 1;
         m_mcCondition = m_mainView["fla_mcCondition"] as MovieClip;
         m_txtDescribe = new F_label(m_mainView["fla_txtDescribe"] as TextField);
         m_mcLevel = m_mcCondition["fla_mcReputationLevel"] as MovieClip;
         m_mcLevel.gotoAndStop(1);
         m_txtNumber = new F_label(m_mcCondition["fla_txtNumber"] as TextField);
         m_btnRandom = new F_button(m_mainView["fla_btnRandom"] as SimpleButton);
         m_btnRandom.addEventListener("click",onClickHandler);
         m_btnCommit = new F_button(m_mainView["fla_btnCommit"] as SimpleButton);
         m_btnCommit.addEventListener("click",onClickHandler);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         m_btnCancel.addEventListener("click",onClickHandler);
         super.createChildren();
         this.refresh();
      }
      
      private function onChangeDescribe(param1:MouseEvent = null) : void
      {
         var _loc4_:int = int(UnitedNationsModule.getInstance().priData[1]);
         if(_loc4_ == 0)
         {
            m_mcCondition.visible = false;
            m_txtDescribe.visible = true;
            m_btnRandom.visible = true;
            m_btnCommit.x = 465;
            return;
         }
         var _loc5_:Array = m_checkBoxGroup.getSelectedArr();
         if(_loc5_ == null || _loc5_.length == 0)
         {
            m_mcCondition.visible = false;
            m_txtDescribe.visible = true;
            return;
         }
         m_mcCondition.visible = true;
         m_txtDescribe.visible = false;
         var _loc2_:int = int(UnitedNationsModule.getInstance().reputation[_loc5_[0]]);
         var _loc3_:Object = UnitedNationsXMLData.getInstance().getLevelByExp(_loc2_);
         m_mcLevel.gotoAndStop(_loc3_["level"]);
         if(_loc2_ > 60000)
         {
            m_txtNumber.text = "0";
         }
         else
         {
            m_txtNumber.text = String(60000 - _loc2_);
         }
      }
      
      private function refresh() : void
      {
         var _loc1_:int = 0;
         m_checkBoxGroup.selectLimit = 0;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_checkBoxGroup.unSelectItem(_loc1_);
            _loc1_++;
         }
         m_checkBoxGroup.selectLimit = 1;
         var _loc2_:int = 220;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcItems[_loc1_].visible = true;
            m_mcItems[_loc1_].x = _loc2_;
            _loc2_ += 142;
            _loc1_++;
         }
         var _loc3_:int = int(UnitedNationsModule.getInstance().priData[1]);
         if(_loc3_ == 0)
         {
            m_mcCondition.visible = false;
            m_txtDescribe.visible = true;
            return;
         }
         _loc2_ = 285;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            if(_loc1_ + 1 == _loc3_)
            {
               m_mcItems[_loc1_].visible = false;
            }
            else
            {
               m_mcItems[_loc1_].x = _loc2_;
               _loc2_ += 142;
            }
            _loc1_++;
         }
         m_mcItems[_loc3_ - 1].visible = false;
         m_btnRandom.visible = false;
         m_btnCommit.x = 290;
         onChangeDescribe();
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case m_btnRandom:
               this.windowClose();
               Send.requestEnterNation(0,1);
               break;
            case m_btnCommit:
               commitChoice();
               break;
            case m_btnCancel:
               this.windowClose();
         }
      }
      
      private function commitChoice() : void
      {
         var _loc1_:Array = m_checkBoxGroup.getSelectedArr();
         if(!_loc1_ || _loc1_.length == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请选择要加入的国家");
            return;
         }
         this.windowClose();
         Send.requestEnterNation(_loc1_[0]);
      }
   }
}

