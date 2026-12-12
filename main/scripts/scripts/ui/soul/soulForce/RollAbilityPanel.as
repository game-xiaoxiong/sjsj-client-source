package ui.soul.soulForce
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.HintTextControl;
   import control.MoneyControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.mission.MissionModule;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.soul.SoulControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class RollAbilityPanel extends F_window
   {
      
      public static var g_rollResult:int;
      
      public static var g_abilityLevel:int;
      
      public static var g_freeSeal:int = 1;
      
      public static var m_itemNums:int = 0;
      
      public static var m_elements:Array = [];
      
      public static var m_sealList:Array = [];
      
      private var m_gridList:Vector.<ElementRenderer>;
      
      private var m_myElement:ElementIcon;
      
      private var m_resetBtn:F_button;
      
      private var m_startBtn:F_button;
      
      private var m_okBtn:F_button;
      
      private var m_cancelBtn:F_button;
      
      private var m_freeSeal:F_label;
      
      private var m_needGold:F_label;
      
      private var m_myGold:F_label;
      
      private var m_soulSlot:int;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_sealCount:int;
      
      private var m_sealExpend:int;
      
      private var m_rollMovie:MovieClip;
      
      private var m_data:PropBaseData;
      
      private var m_consumptionTimes:F_label;
      
      private var m_soulPointTimes:F_label;
      
      private var m_mcHigher:MovieClip;
      
      private var m_hasFree:Boolean;
      
      private var m_soulSlotData:SoulSlotData;
      
      private var m_selectSoulForcePos:int = 1;
      
      private var m_noAlert:Boolean;
      
      public function RollAbilityPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         moveable = false;
         hasMask = true;
         this.closeByEsc = false;
         m_resourceList = ["RollAbility_Panel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SoulForce_RollAbility") as MovieClip;
         m_resetBtn = new F_button(m_mainView["fla_btnReset"]);
         m_startBtn = new F_button(m_mainView["fla_btnStart"]);
         m_okBtn = new F_button(m_mainView["fla_btnOK"]);
         m_cancelBtn = new F_button(m_mainView["fla_btnCancel"]);
         m_myGold = new F_label(m_mainView["fla_textMyGold"]);
         m_rollMovie = m_mainView["fla_mcRollMovie"];
         m_rollMovie.gotoAndStop(1);
         m_rollMovie.addFrameScript(109,onShowResult);
         m_myElement = new ElementIcon();
         m_soulAvatar = new ResetBitmap();
         m_startBtn.addEventListener("click",onStartRoll);
         m_resetBtn.addEventListener("click",onResetSeal);
         m_okBtn.addEventListener("click",onOkBtnClick);
         m_cancelBtn.addEventListener("click",onCancelBtnClick);
         m_okBtn.visible = false;
         m_cancelBtn.visible = false;
         m_consumptionTimes = new F_label(m_mainView["fla_consumptionTimes"]);
         m_consumptionTimes.bold = true;
         m_soulPointTimes = new F_label(m_mainView["fla_soulPointTimes"]);
         m_soulPointTimes.bold = true;
         m_mainView["fla_mcSoulAvatar"].addChild(m_soulAvatar);
         m_mainView["fla_mcRollMovie"]["fla_mcElements"]["fla_mcMyElement"].addChild(m_myElement);
         m_mcHigher = m_mainView["fla_mcHigher"];
         m_data = new PropBaseData();
         initGrid();
         initEvent();
         super.createChildren();
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         refresh();
         if(g_rollResult != 0)
         {
            showResultOffLine(g_rollResult,g_abilityLevel);
         }
      }
      
      override public function show() : void
      {
         super.show();
         MissionModule.getInstance().taskListVisible = false;
      }
      
      override public function hide() : void
      {
         super.hide();
         MissionModule.getInstance().taskListVisible = true;
      }
      
      public function refresh() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_hasFree = false;
         m_soulSlot = RollAbilityControl.g_currentSlotID;
         m_myGold.text = MoneyControl.getInstance().gold.toString();
         if(RollAbilityControl.g_highter == 12058)
         {
            m_consumptionTimes.text = "剩余" + (35 - RollAbilityControl.g_consumeptionTimes).toString() + "次必出稀有魂解";
            m_mcHigher.visible = true;
            m_consumptionTimes.visible = true;
            m_soulPointTimes.visible = true;
         }
         else
         {
            m_mcHigher.visible = false;
            m_consumptionTimes.visible = false;
            m_soulPointTimes.visible = false;
         }
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(m_soulSlot);
         m_soulSlotData = _loc1_;
         if(_loc1_)
         {
            m_soulAvatar.getBitmapDataByStr(DataSoulAvatarControl.getInstance().getSoulAvata(_loc1_.ball.itemId).bodyName);
            if(_loc1_.ball.itemId == 10210)
            {
               m_soulAvatar.x = -50;
               m_soulAvatar.y = -50;
            }
            else
            {
               m_soulAvatar.x = 0;
               m_soulAvatar.y = 0;
            }
         }
         if(_loc1_.ball.m_soulImproveQuality == 6)
         {
            m_soulPointTimes.text = "";
         }
         else
         {
            m_soulPointTimes.text = "洗魂后可获得20魂点";
         }
         m_selectSoulForcePos = m_data.soulForcePos;
         updateGrid();
      }
      
      public function onRollResult(param1:int, param2:int) : void
      {
         g_rollResult = param1;
         g_abilityLevel = param2;
         m_data.setExtendAbility(param1,param2);
         trace("洗到的魂解Id:" + m_data.extendAbility);
         m_myElement.update(m_data,3);
         m_rollMovie.gotoAndPlay(1);
         m_myElement.visible = false;
      }
      
      private function showResultOffLine(param1:int, param2:int) : void
      {
         m_data.setExtendAbility(param1,param2);
         m_myElement.update(m_data,3);
         m_rollMovie.gotoAndStop(m_rollMovie.totalFrames);
         m_myElement.visible = false;
         onShowResult();
      }
      
      private function onShowResult() : void
      {
         m_myElement.visible = true;
         m_okBtn.visible = true;
         m_cancelBtn.visible = true;
         m_startBtn.visible = false;
         m_resetBtn.visible = false;
         m_consumptionTimes.text = "剩余" + (35 - RollAbilityControl.g_consumeptionTimes1).toString() + "次必出稀有魂解";
         if(m_soulSlotData.ball.m_soulImproveQuality == 6)
         {
            m_soulPointTimes.text = "";
         }
         else
         {
            m_soulPointTimes.text = "获得20魂点";
         }
         m_myGold.text = MoneyControl.getInstance().gold.toString();
      }
      
      private function initGrid() : void
      {
         var _loc3_:ElementRenderer = null;
         var _loc2_:int = 0;
         var _loc1_:String = null;
         m_gridList = new Vector.<ElementRenderer>();
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            _loc1_ = "fla_mcElementGrid" + _loc2_.toString();
            _loc3_ = new ElementRenderer(m_mainView["fla_mcRollMovie"]["fla_mcElements"][_loc1_]);
            _loc3_.addEventListener("click",onSealElementHandler);
            m_gridList.push(_loc3_);
            _loc2_++;
         }
      }
      
      private function initEvent() : void
      {
      }
      
      private function onSealElementHandler(param1:MouseEvent) : void
      {
         var _prompt:PromptMsgCanCallBack;
         var _fee:int;
         var _msg:String;
         var _yesCallBack:Function;
         var _evt:MouseEvent = param1;
         var _grid:ElementRenderer = _evt.target as ElementRenderer;
         if(_grid.mouseEnabled == false)
         {
            return;
         }
         if(_grid.seal)
         {
            m_sealCount = m_sealCount - 1;
            _grid.seal = !_grid.seal;
            m_sealList[_grid.elementIndex] = _grid.seal;
            m_sealExpend = getFeedByCount(m_sealCount);
            if(m_sealCount == 2 && m_hasFree == false)
            {
               m_sealExpend += getFeedByCount(1);
            }
         }
         else
         {
            if(m_sealCount >= 3)
            {
               _prompt = new PromptMsgCanCallBack("最多只能封印3个属性","提示信息",1,null);
               _prompt.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_prompt);
               return;
            }
            if(_grid.elementIndex > 7 && RollAbilityControl.g_consumeptionTimes > 25)
            {
               _prompt = new PromptMsgCanCallBack("稀有魂解概率提升后，无法封印稀有魂解","提示信息",1,null);
               _prompt.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_prompt);
               return;
            }
            _fee = getFeedByCount(m_sealCount + 1);
            if(m_sealExpend + _fee > MoneyControl.getInstance().gold)
            {
               HintTextControl.getInstance().showMsgById(903,PayJs.ShowPayView);
               return;
            }
            if(m_sealCount <= 0)
            {
               if(g_freeSeal != 0)
               {
                  _msg = "是否花" + _fee + "元宝封印一个属性？";
               }
            }
            else
            {
               _msg = "是否花" + _fee.toString() + "元宝再封印一个属性？";
            }
            _yesCallBack = function():void
            {
               m_sealCount = m_sealCount + 1;
               _grid.seal = !_grid.seal;
               m_sealList[_grid.elementIndex] = _grid.seal;
               m_sealExpend += getFeedByCount(m_sealCount);
               m_myGold.text = (MoneyControl.getInstance().gold - m_sealExpend).toString();
            };
            if(g_freeSeal != 0 || m_sealCount != 0)
            {
               _prompt = new PromptMsgCanCallBack(_msg,"提示信息",2,_yesCallBack);
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               _yesCallBack();
            }
         }
         m_myGold.text = (MoneyControl.getInstance().gold - m_sealExpend).toString();
      }
      
      private function getFeedByCount(param1:int) : int
      {
         if(g_freeSeal == 0)
         {
            param1 -= 1;
            m_hasFree = true;
         }
         if(param1 <= 0)
         {
            return 0;
         }
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propSealAbility");
         var _loc3_:Object = _loc2_[param1];
         return _loc3_["golden_num"];
      }
      
      private function onOkBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(m_soulSlot);
         if(_loc4_ && _loc4_.ball)
         {
            _loc3_ = "是否把【" + SoulAbilityExtend.getInstance().getDataByIndex(_loc4_.ball.getExtendAbilityIndex()).abilityName + "】替换为【" + SoulAbilityExtend.getInstance().getDataByIndex(m_data.getExtendAbilityIndex()).abilityName + "】？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",2,confirmClickOK);
            if(SoulControl.getInstance()._currentHunJieQuality <= 2)
            {
               if(_loc4_.ball.abilityBrokenLvl > 0)
               {
                  _loc2_.tipContent = "注意：替换魂解将会把当前已有的魂力经验清零并且等级变为10级(魂力品质保持不变)";
               }
               else
               {
                  _loc2_.tipContent = "注意：替换魂解将会把当前已有的魂力经验清零并且等级变为2级(魂力品质保持不变)";
               }
            }
            else if(_loc4_.ball.abilityBrokenLvl >= 10)
            {
               _loc2_.tipContent = "注意：替换魂解后当前已有的魂力经验不变(等级和魂力品质保持不变)";
            }
            else
            {
               _loc2_.tipContent = "注意：替换魂解将会把当前已有的魂力经验清零(等级和魂力品质保持不变)";
            }
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function confirmClickOK() : void
      {
         Send.sendChooseAbility(1);
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(m_soulSlot);
         if(_loc1_ && _loc1_.ball)
         {
            _loc1_.ball.soulBallAbilityExp = 0;
         }
         hide();
         g_rollResult = 0;
         g_abilityLevel = 0;
      }
      
      private function onCancelBtnClick(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(m_soulSlot);
         if(_loc5_ && _loc5_.ball)
         {
            if(RollAbilityControl.g_highter != 12058 || m_data.getExtendAbilityIndex() > 7 || !this.m_noAlert)
            {
               if(RollAbilityControl.g_highter == 12058 && m_data.getExtendAbilityIndex() > 7)
               {
                  _loc2_ = m_itemNums;
                  if(_loc2_ > 0)
                  {
                     _loc4_ = "确认不替换为稀有魂解【<font color=\'#FF0000\'>" + SoulAbilityExtend.getInstance().getDataByIndex(m_data.getExtendAbilityIndex()).abilityName + "</font>】，\n" + "选择获得<font color=\'#FF0000\'>魂晶*" + _loc2_ + "</font>？";
                  }
                  else
                  {
                     _loc4_ = "确认不替换为稀有魂解【<font color=\'#FF0000\'>" + SoulAbilityExtend.getInstance().getDataByIndex(m_data.getExtendAbilityIndex()).abilityName + "</font>】？\n";
                  }
               }
               else
               {
                  _loc4_ = "确认不替换为【" + SoulAbilityExtend.getInstance().getDataByIndex(m_data.getExtendAbilityIndex()).abilityName + "】？\n" + "（洗魂珠已消耗）";
               }
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"提示",2,confirmClickCancel);
               _loc3_.yesLabel = "确定";
               _loc3_.noLabel = "取消";
               if(RollAbilityControl.g_highter == 12058 && m_data.getExtendAbilityIndex() < 8)
               {
                  _loc3_.checkLabel = "本次登录不再提示";
                  _loc3_.checkBoxCallBack = onCheckBoxCallBack;
               }
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               confirmClickCancel();
            }
         }
      }
      
      private function confirmClickCancel() : void
      {
         hide();
         g_rollResult = 0;
         g_abilityLevel = 0;
         Send.sendChooseAbility(0);
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         this.m_noAlert = param1;
      }
      
      private function onResetSeal(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         m_sealCount = 0;
         m_sealExpend = 0;
         m_sealList = [];
         _loc2_ = 0;
         while(_loc2_ < m_gridList.length)
         {
            m_gridList[_loc2_].seal = false;
            _loc2_++;
         }
         refresh();
      }
      
      private function onStartRoll(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < m_sealList.length)
         {
            if(m_sealList[_loc3_] == true)
            {
               _loc2_.push(_loc3_);
            }
            _loc3_++;
         }
         if(_loc2_.length > 3)
         {
            _loc2_.length = 3;
         }
         setGridMouseEnabled(false);
         m_resetBtn.enabled = false;
         m_startBtn.enabled = false;
         m_closeBtn.visible = false;
         Send.changeSoulAbilit(m_soulSlot,_loc2_);
      }
      
      private function updateGrid() : void
      {
         var _loc2_:ElementRenderer = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_gridList.length)
         {
            _loc2_ = m_gridList[_loc1_];
            if(_loc1_ < m_elements.length)
            {
               _loc2_.elementIndex = m_elements[_loc1_];
            }
            else
            {
               _loc2_.elementIndex = 0;
            }
            _loc1_++;
         }
      }
      
      private function setGridMouseEnabled(param1:Boolean) : void
      {
         var _loc3_:ElementRenderer = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_gridList.length)
         {
            _loc3_ = m_gridList[_loc2_];
            _loc3_.mouseEnabled = param1;
            _loc2_++;
         }
      }
      
      override public function windowClose() : void
      {
         var _loc2_:String = "已经消耗了 洗魂珠 确定关闭魂力洗练？";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"提示",2,confirmClose);
         _loc1_.yesLabel = "确定";
         _loc1_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function confirmClose() : void
      {
         super.windowClose();
         g_rollResult = 0;
         g_abilityLevel = 0;
         Send.sendCloseRollSoulForce();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         setGridMouseEnabled(true);
         onResetSeal(null);
         m_startBtn.enabled = true;
         m_closeBtn.visible = true;
         m_myElement.clear();
         m_resetBtn.enabled = true;
         m_rollMovie.gotoAndStop(1);
         m_startBtn.visible = true;
         m_resetBtn.visible = true;
         m_okBtn.visible = false;
         m_cancelBtn.visible = false;
      }
   }
}

