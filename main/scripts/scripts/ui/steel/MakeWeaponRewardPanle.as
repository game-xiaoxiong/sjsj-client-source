package ui.steel
{
   import cfg.Global;
   import control.catchAnything.CatchItemResControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class MakeWeaponRewardPanle extends F_window
   {
      
      private var m_mcNPC:MovieClip;
      
      private var m_txtDes:F_label;
      
      private var m_grid:F_absGrid;
      
      public function MakeWeaponRewardPanle(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["MakerWeaponRewardUI"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         update();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_MakerWeaponReward_Main") as MovieClip;
         this.initName();
         super.createChildren();
         update();
      }
      
      private function initName() : void
      {
         var _loc1_:SimpleButton = m_mainView["fla_btnGet"];
         _loc1_.addEventListener("click",onBtnClick);
         m_mcNPC = m_mainView["fla_mcNPC"];
         m_mcNPC.stop();
         m_txtDes = new F_label(m_mainView["fla_txtDes"]);
         m_mainView["fla_txtName"].text = GameData.me.name + ":";
         m_grid = new F_absGrid(1,m_mainView["fla_mcGrid"]);
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().autoDestroyText("领取成功");
         this.hide();
      }
      
      public function update() : void
      {
         var _loc5_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = CatchItemResControl.getInstance().weaponId;
         var _loc6_:String = MakerSteelData.instance.getRewardTips(_loc3_);
         var _loc1_:String = MakerSteelData.instance.getRewardIds(_loc3_);
         if(_loc1_ != "")
         {
            _loc5_ = _loc1_.split(/,/);
            for each(var _loc2_:int in _loc5_)
            {
               _loc4_ = GameData.g_propList.getProp(_loc2_);
               _loc4_.curHeapNum = 1;
               m_grid.addOrUpdateIcon(_loc4_);
            }
         }
         m_txtDes.text = _loc6_;
         m_mcNPC.gotoAndStop(_loc3_);
      }
   }
}

