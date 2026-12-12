package func.awake.newItem
{
   import animation.ITween;
   import control.TimeManage;
   import control.TweenControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.awake.AwakeControll;
   import func.awake.AwakeData;
   import func.awake.item.AwakeContent;
   import func.awake.item.IAwakeContent;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.awake.AwakeSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonNumDialogControl;
   import ui.commonComponent.SelectNumDialogParam;
   import ui.prompt.PromptControl;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class AwakeContent6 extends AwakeContent implements IAwakeContent, ITween
   {
      
      private var m_mcPlayDes:MovieClip;
      
      private var m_btnShowDse:F_button;
      
      private var m_vecBars:Vector.<F_progressBar>;
      
      private var m_mcBG:MovieClip;
      
      private var m_mcSleep:MovieClip;
      
      private var m_btnGet:F_button;
      
      private var m_btnAdd:F_button;
      
      private var m_btnBattle:F_button;
      
      private var m_btnBuy:F_button;
      
      private var m_txtNum:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_txtCompelte:F_label;
      
      private var m_mcHasGetReward:MovieClip;
      
      private var m_enterTime:F_label;
      
      private var m_mcHasAdd:MovieClip;
      
      private var m_mcNotAdd:MovieClip;
      
      private var m_mcAddSpeed:MovieClip;
      
      private var m_mcQue:MovieClip;
      
      private var m_txtDes:F_label;
      
      public function AwakeContent6(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initView() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc2_:PropBaseData = null;
         var _loc1_:int = 0;
         _loc3_ = new F_absGrid(0,m_mcView["fla_mcGrid0"]);
         _loc2_ = GameData.g_propList.getProp(30174);
         _loc2_.curHeapNum = 1;
         _loc3_.addOrUpdateIcon(_loc2_);
         m_vecBars = new Vector.<F_progressBar>();
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            m_vecBars.push(new F_progressBar(m_mcView["fla_mcBar" + _loc1_]));
            m_vecBars[_loc1_].maxValue = AwakeData.instance.getAllComplete();
            _loc1_++;
         }
         m_btnGet = new F_button(m_mcView["fla_btnGo1"]);
         m_btnGet.addEventListener("click",onGo1);
         m_btnAdd = new F_button(m_mcView["fla_btnGo2"]);
         m_btnAdd.addEventListener("click",onGo2);
         m_btnGet = new F_button(m_mcView["fla_btnGet"]);
         m_btnGet.addEventListener("click",onGet);
         m_btnAdd = new F_button(m_mcView["fla_btnAdd"]);
         m_btnAdd.addEventListener("click",onAdd);
         m_btnBuy = new F_button(m_mcView["fla_btnBuy"]);
         m_btnBuy.addEventListener("click",onBuy);
         m_txtNum = new F_label(m_mcView["fla_txtNum"]);
         m_txtNum.text = "";
         m_txtTime = new F_label(m_mcView["fla_txtTime"]);
         m_txtTime.text = "";
         m_txtCompelte = new F_label(m_mcView["fla_txtComplete"]);
         m_txtCompelte.text = "";
         m_mcHasGetReward = m_mcView["fla_mcGetItem"];
         m_mcHasGetReward.visible = false;
         m_txtDes = new F_label(m_mcView["fla_txtDes"]);
         m_txtDes.text = "";
         updateView();
      }
      
      override public function updateView() : void
      {
         if(m_mcView == null)
         {
            return;
         }
         m_txtNum.text = AwakeData.instance.iMoonNum.toString();
         var _loc2_:int = AwakeData.instance.AddTime;
         var _loc1_:int = AwakeData.instance.iStateSecondReward;
         if(_loc1_ != 2)
         {
            _loc2_ = 0;
         }
         m_txtTime.text = CommonUtils.getChangeTimeFormat(_loc2_,2);
         if(_loc2_ > 0)
         {
            m_txtTime.visible = true;
         }
         else
         {
            m_txtTime.visible = false;
            m_btnAdd.visible = true;
         }
         var _loc4_:Number = AwakeData.instance.iCompleteProgress * 100 / AwakeData.instance.getAllComplete();
         if(_loc4_ > 100)
         {
            _loc4_ = 100;
         }
         m_txtCompelte.text = _loc4_.toFixed(2) + "%";
         for each(var _loc6_:F_progressBar in m_vecBars)
         {
            _loc6_.nowValue = AwakeData.instance.iCompleteProgress;
            _loc6_.visible = false;
         }
         var _loc3_:int = AwakeData.instance.getAwakeWeaponState();
         m_vecBars[0].visible = true;
         m_mcHasGetReward.visible = false;
         m_btnGet.visible = true;
         switch(_loc1_)
         {
            case 0:
               m_btnGet.appGrey(false);
               break;
            case 1:
               m_mcHasGetReward.visible = true;
               m_btnGet.visible = false;
               break;
            case 2:
               m_btnGet.appGrey(true);
         }
         var _loc5_:int = AwakeData.instance.endTime;
         if(_loc5_ > 0)
         {
            if(_loc2_ > 0)
            {
               m_txtDes.text = "当前完成探索进度还需要" + TimeManage.getInstance().getTimeHour(_loc5_) + "\n\n当前速度" + (int(AwakeData.instance.getKeyByIndex(1,"SpeedAcc")) + int(AwakeData.instance.getKeyByIndex(1,"SpeedNight")));
            }
            else
            {
               m_txtDes.text = "当前完成探索进度还需要" + TimeManage.getInstance().getTimeHour(_loc5_) + "\n\n当前速度" + AwakeData.instance.getKeyByIndex(1,"SpeedNight");
            }
         }
         else
         {
            m_txtDes.text = "领取秘药";
         }
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
            return;
         }
         AwakeSend.requestGetAwakeStore();
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         var _loc4_:int = AwakeData.instance.iStateSecondReward;
         if(_loc4_ != 2)
         {
            PromptControl.getInstance().autoDestroyText("探索进度已经满了，不用再加速了哦");
            return;
         }
         var _loc3_:int = AwakeData.instance.iMoonNum;
         if(_loc3_ <= 0)
         {
            PromptControl.getInstance().autoDestroyText("识海之目不足，快去收集识海之目哦");
            return;
         }
         var _loc2_:int = AwakeData.instance.getCanUseMoonStoreNum();
         if(_loc2_ <= 0)
         {
            PromptControl.getInstance().autoDestroyText("你用得识海之目太多了哦，加速时间不能超过30分钟");
            return;
         }
         var _loc5_:SelectNumDialogParam = new SelectNumDialogParam();
         _loc5_.title = "加速";
         _loc5_.tip = "";
         _loc5_.tip = "";
         _loc5_.mainType = 16;
         _loc5_.resType = 138;
         _loc5_.strNeed = "可加速分钟：";
         _loc5_.perNum = 10;
         _loc5_.isCheck = false;
         _loc5_.okCallback = okCallback;
         _loc5_.maxLimit = _loc2_;
         _loc5_.content = "当前拥有识海之目：" + _loc3_ + "个\n选择使用数量：";
         CommonNumDialogControl.getInstance().openDialog(_loc5_);
      }
      
      private function okCallback(param1:int) : void
      {
         AwakeSend.requestUseMoonStore(param1);
         AwakeSend.requestawakeWeapon();
      }
      
      private function onDingDang(param1:MouseEvent) : void
      {
         var _loc2_:int = AwakeData.instance.iStateSecondReward;
         if(_loc2_ != 2)
         {
            PromptControl.getInstance().autoDestroyText("探索进度已经满了");
            return;
         }
         AwakeSend.requestawakeWeapon();
      }
      
      private function onEnterBattle(param1:MouseEvent) : void
      {
         var _loc2_:int = RoomControl.getInstance().getAdventuneTime(216502);
         AdventureMapContorl.getInstance().openToPass(216502);
         AwakeControll.instance.onClosePanle();
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      private function onGo1(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(216992);
         AwakeControll.instance.onClosePanle();
      }
      
      private function onGo2(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(160562);
         AwakeControll.instance.onClosePanle();
      }
      
      override public function setVisible(param1:Boolean) : void
      {
         super.setVisible(param1);
         if(param1)
         {
            TweenControl.getInstance().addTween(this);
            AwakeSend.requestawakeSunRuSecondData();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         updateView();
      }
      
      public function destroy() : void
      {
      }
      
      override public function onClosePanle(param1:Boolean) : void
      {
         if(param1)
         {
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
   }
}

