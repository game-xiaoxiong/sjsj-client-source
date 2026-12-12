package func.unifyWorld
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.loading.FightLoadingControl;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_McNumber;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class ArmyListItems
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_armySlot:MovieClip;
      
      private var m_lvLabel:F_label;
      
      private var m_headholder:MovieClip;
      
      private var m_headBitmap:ResetBitmap;
      
      private var m_armyCloseBtn:F_button;
      
      private var m_armyCountMc:F_McNumber;
      
      private var m_flac1:MovieClip;
      
      private var m_flac2:MovieClip;
      
      private var m_flac3:MovieClip;
      
      private var m_flac4:MovieClip;
      
      private var m_selectArmy:F_button;
      
      private var m_notOpenLabel:F_label;
      
      public function ArmyListItems(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         this.initName();
      }
      
      private function initName() : void
      {
         this.m_armySlot = this.m_content["fla_mcArmySlot"] as MovieClip;
         this.m_lvLabel = new F_label(this.m_armySlot["fla_textLevel"] as TextField);
         this.m_headholder = this.m_armySlot["fla_mcAvatarHolder"] as MovieClip;
         this.m_armyCloseBtn = new F_button(this.m_content["fla_BtnArmyClose"]);
         this.m_armyCountMc = new F_McNumber(m_content["fla_mcNum"],FightLoadingControl.RED_NUM_ARR);
         this.m_selectArmy = new F_button(this.m_content["fla_btnSelectArmy"]);
         this.m_notOpenLabel = new F_label(this.m_content["fla_textNotOpen"] as TextField);
         this.m_headBitmap = new ResetBitmap();
         this.m_headholder.addChild(this.m_headBitmap);
         this.addEvents();
         this.update();
      }
      
      private function addEvents() : void
      {
         this.m_armyCloseBtn.addEventListener("click",onArmyCloseClicked);
         this.m_selectArmy.addEventListener("click",onSelectArmyClicked);
      }
      
      private function onArmyCloseClicked(param1:MouseEvent) : void
      {
      }
      
      private function onSelectArmyClicked(param1:MouseEvent) : void
      {
      }
      
      public function update() : void
      {
         this.updateArmySlots();
         this.updateCompnents();
         this.updateNumMc();
      }
      
      public function updateCompnents() : void
      {
         this.m_armyCloseBtn.visible = false;
         this.m_selectArmy.enabled = false;
         if(this.m_index == 0)
         {
            this.m_notOpenLabel.visible = false;
            this.m_lvLabel.text = "Lv.35";
         }
      }
      
      public function updateNumMc() : void
      {
         this.controlNumMcByNum(1);
      }
      
      private function controlNumMcByNum(param1:int) : void
      {
         this.m_armyCountMc.setNumber(param1);
      }
      
      public function updateArmySlots() : void
      {
         var _loc1_:Date = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:String = null;
         if(this.m_index == 0)
         {
            _loc1_ = new Date();
            _loc1_ = DateManage.getInstance().getCheckedTime();
            _loc3_ = _loc1_.dateUTC;
            _loc2_ = _loc3_ - 8;
            if(_loc2_ > 0)
            {
               _loc4_ = DistributeArmyModule.getInstance().getArmyAttributeDataById(_loc2_).itemResource;
               this.m_headBitmap.getBitmapDataByStr(_loc4_);
            }
         }
      }
   }
}

