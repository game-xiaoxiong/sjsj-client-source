package ui.steel
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.makesteel.MakeSteelSend;
   import ui.commonComponent.CommonNumDialogControl;
   import ui.commonComponent.SelectNumDialogParam;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class MakerHammerPanle extends F_window
   {
      
      private var m_btnMake:F_button;
      
      private var m_txtSteelNum:F_label;
      
      private var m_txtHammerNum:F_label;
      
      public function MakerHammerPanle(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["MakeHammerUI"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Hammer_MainView_Mc") as MovieClip;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc2_:PropBaseData = null;
         var _loc1_:int = 0;
         m_btnMake = new F_button(m_mainView["fla_btnMake"]);
         m_btnMake.addEventListener("click",onBtnClick);
         m_txtSteelNum = new F_label(m_mainView["fla_txtSteelNum"]);
         m_txtHammerNum = new F_label(m_mainView["fla_txtHammerNum"]);
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            _loc3_ = new F_absGrid(_loc1_,m_mainView["fla_mcGrid" + _loc1_]);
            _loc2_ = GameData.g_propList.getProp(30098 + _loc1_);
            _loc2_.curHeapNum = 1;
            _loc3_.addOrUpdateIcon(_loc2_);
            _loc1_++;
         }
         updateData();
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:SelectNumDialogParam = new SelectNumDialogParam();
         _loc2_.title = "炼制精铁锤";
         _loc2_.tip = "";
         _loc2_.strIsNotNum = "精铁不足，打败远航混沌可获";
         _loc2_.resType = 30;
         _loc2_.perNum = MakerSteelData.instance.getPerHammerGold();
         _loc2_.isCheckBag = false;
         _loc2_.okCallback = okCallback;
         _loc2_.maxLimit = MakerSteelData.instance.getHammerNum();
         _loc2_.content = "请输入您要炼制的数量";
         CommonNumDialogControl.getInstance().openDialog(_loc2_);
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      public function updateData() : void
      {
         m_txtSteelNum.text = MakerSteelData.instance.steelNum.toString();
         m_txtHammerNum.text = MakerSteelData.instance.getHammerNum().toString();
      }
      
      private function okCallback(param1:int) : void
      {
         MakeSteelSend.requestMakeStove(param1);
      }
   }
}

