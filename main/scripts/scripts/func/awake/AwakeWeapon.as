package func.awake
{
   import cfg.Global;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import net.protocol.awake.AwakeSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class AwakeWeapon extends CommonWindow
   {
      
      private var m_txtFireNum:F_label;
      
      private var m_btnReMake:F_button;
      
      private var m_btnGetReward:F_button;
      
      private var m_btnEnter1:F_button;
      
      private var m_btnEnter2:F_button;
      
      private var m_txtEnter1:F_label;
      
      private var m_txtEnter2:F_label;
      
      private var m_mcHasGet:MovieClip;
      
      private var m_txtComp:F_label;
      
      private var m_mcWeapon:MovieClip;
      
      private var m_mcWeapon1:MovieClip;
      
      private var m_spriteMask:Sprite;
      
      public function AwakeWeapon(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         this.moveable = false;
         resourceName = "awakeweaponUI";
         mainViewClass = "awake_weaponUI";
      }
      
      override public function show() : void
      {
         super.show();
         if(m_mcWeapon)
         {
            m_mcWeapon.gotoAndPlay(1);
            m_mcWeapon1.gotoAndPlay(1);
         }
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         onUpdate();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         m_mcWeapon.stop();
         m_mcWeapon1.stop();
      }
      
      private function initPanel() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         _loc2_ = new F_absGrid(0,m_mainView["fla_mcShowGrid"]);
         _loc1_ = GameData.g_propList.getProp(30111);
         _loc1_.curHeapNum = 1;
         _loc2_.addOrUpdateIcon(_loc1_);
         _loc2_ = new F_absGrid(1,m_mainView["fla_mcShowGrid1"]);
         _loc1_ = GameData.g_propList.getProp(300564);
         _loc1_.curHeapNum = 1;
         _loc2_.addOrUpdateIcon(_loc1_);
         m_txtFireNum = new F_label(m_mainView["fla_txtItemNum"]);
         m_txtFireNum.text = "";
         m_btnReMake = new F_button(m_mainView["fla_btnReMake"]);
         m_btnReMake.addEventListener("click",onClickReMake);
         m_btnGetReward = new F_button(m_mainView["fla_btnGetReward"]);
         m_btnGetReward.addEventListener("click",onClickgetReward);
         m_btnEnter1 = new F_button(m_mainView["fla_btnEnter1"]);
         m_btnEnter1.addEventListener("click",onClickEnter1);
         m_btnEnter2 = new F_button(m_mainView["fla_btnEnter2"]);
         m_btnEnter2.addEventListener("click",onClickEnter2);
         m_txtEnter1 = new F_label(m_mainView["fla_txtEnterNum1"]);
         m_txtEnter1.text = "";
         m_txtEnter2 = new F_label(m_mainView["fla_txtEnterNum2"]);
         m_txtEnter2.text = "";
         m_mcHasGet = m_mainView["fla_mcGetItem0"];
         m_mcHasGet.visible = false;
         m_txtComp = new F_label(m_mainView["fla_txtComplete"]);
         m_txtComp.text = "";
         m_mcWeapon = m_mainView["fla_mcWeapon"];
         m_mcWeapon1 = m_mainView["fla_mcWeapon1"];
         m_mcWeapon.filters = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,0.8,0])];
         m_spriteMask = new Sprite();
         m_spriteMask.x = m_mcWeapon.x;
         m_spriteMask.y = m_mcWeapon.y;
         m_spriteMask.graphics.beginFill(4095);
         m_spriteMask.graphics.drawRect(0,-40,m_mcWeapon.width + 40,m_mcWeapon.height + 40);
         m_spriteMask.graphics.endFill();
         m_mcWeapon.mask = m_spriteMask;
         m_mainView.addChild(m_spriteMask);
         onUpdate();
      }
      
      public function onUpdate() : void
      {
         var _loc1_:int = 0;
         if(m_mainView == null)
         {
            return;
         }
         var _loc3_:int = AwakeData.instance.getAwakeFireByIndex(AwakeData.instance.index);
         m_txtFireNum.text = _loc3_.toString();
         var _loc2_:Boolean = AwakeData.instance.isComplete();
         if(!_loc2_ && _loc3_ > 0)
         {
            m_btnReMake.appGrey(false);
         }
         else
         {
            m_btnReMake.appGrey(true);
         }
         if(_loc2_)
         {
            _loc1_ = AwakeData.instance.getAwakeRewardByIndex(AwakeData.instance.index);
            if(_loc1_ == 0)
            {
               m_btnGetReward.visible = true;
               m_btnGetReward.appGrey(false);
               m_mcHasGet.visible = false;
            }
            else
            {
               m_mcHasGet.visible = true;
               m_btnGetReward.visible = false;
            }
         }
         else
         {
            m_btnGetReward.visible = true;
            m_btnGetReward.appGrey(true);
            m_mcHasGet.visible = false;
         }
         var _loc4_:int = AwakeData.instance.getBattleLeftEnterTime();
         m_txtEnter1.text = _loc4_.toString() + "(GP次数+1)";
         m_txtEnter2.text = "每天19:30~20:00\n周六日13:30~14:00";
         m_txtComp.text = AwakeData.instance.getCompleteStr();
         var _loc5_:Number = AwakeData.instance.getCompleteNum();
         m_spriteMask.graphics.clear();
         m_spriteMask.graphics.beginFill(4095);
         m_spriteMask.graphics.drawRect(_loc5_ * m_mcWeapon.width,-40,m_mcWeapon.width + 40,m_mcWeapon.height + 40);
         m_spriteMask.graphics.endFill();
      }
      
      private function onClickReMake(param1:MouseEvent) : void
      {
         AwakeSend.requestReMakeSunRu();
      }
      
      private function onClickgetReward(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(0,1))
         {
            PromptControl.getInstance().autoDestroyText("装扮屋中的格子不够，整理下再来哦");
            return;
         }
         AwakeSend.requestGetReward();
      }
      
      private function onClickEnter1(param1:MouseEvent) : void
      {
         var _loc2_:int = AwakeData.instance.getBattleLeftEnterTime();
         if(_loc2_ <= 0)
         {
            PromptControl.getInstance().autoDestroyText("你今天进入该副本次数太多了，明天再来吧");
            return;
         }
         RoomControl.getInstance().requestAccessToOnePass(AwakeData.instance.battleId1);
         AwakeControll.instance.onClosePanle();
         AwakeControll.instance.onCloseAwakeWeapon();
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      private function exitToWorld(param1:GameEvent) : void
      {
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
         AwakeControll.instance.onOpenAwakeWeaponPanel();
      }
      
      private function onClickEnter2(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(AwakeData.instance.battleId2);
         AwakeControll.instance.onClosePanle();
         AwakeControll.instance.onCloseAwakeWeapon();
      }
   }
}

