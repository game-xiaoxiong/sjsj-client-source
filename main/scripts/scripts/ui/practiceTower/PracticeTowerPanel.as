package ui.practiceTower
{
   import cfg.Global;
   import control.catchCat.CatchCatModule;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import newFunc.DrigBottle.DrigBottleControl;
   import newFunc.thousandTower.ThousandTowerControl;
   import newFunc.thousandTower.WeekAdventureControl;
   import ui.newTower.NewTowerControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class PracticeTowerPanel extends UIComponent
   {
      
      public static const OPEN_CONQUER:String = "OPEN_CONQUER";
      
      public static const BACK:String = "BACK";
      
      public static const OPEN_WOLONG:String = "OPEN_WOLONG";
      
      private static const WOLONG_SELECTED:int = 1;
      
      private static const CONQUER_SELECTED:int = 2;
      
      private var m_content:MovieClip;
      
      private var m_mcConquerShowAnimation:MovieClip;
      
      private var m_conquerGridVec:Vector.<F_absGrid>;
      
      private var m_textConquerEnterCount:F_label;
      
      private var m_mcWolongShowAnimation:MovieClip;
      
      private var m_wolongGridVec:Vector.<F_absGrid>;
      
      private var m_textWolongEnterCount:F_label;
      
      private var m_mcSpeedShowAnimation:MovieClip;
      
      private var m_speedGridVec:Vector.<F_absGrid>;
      
      private var m_textSpeedEnterCount:F_label;
      
      private var m_mcPrepareFightShowAnimation:MovieClip;
      
      private var m_prepareFightGridVec:Vector.<F_absGrid>;
      
      private var m_textPrepareFightEnterCount:F_label;
      
      private var m_mcJianzhongShowAnimation:MovieClip;
      
      private var m_jianzhongGridVec:Vector.<F_absGrid>;
      
      private var m_textJianzhongEnterCount:F_label;
      
      private var m_mcTowerShowAnimation:MovieClip;
      
      private var m_towerGridVec:Vector.<F_absGrid>;
      
      private var m_mcWeekShowAnimation:MovieClip;
      
      private var m_weekGridVec:Vector.<F_absGrid>;
      
      private var m_btnWolong:F_button;
      
      private var m_btnConquer:F_button;
      
      private var m_btnSpeed:F_button;
      
      private var m_btnPrepareFight:F_button;
      
      private var m_btnJianzhong:F_button;
      
      private var m_btnTower:F_button;
      
      private var m_btnWeek:F_button;
      
      private var m_btnClose:F_button;
      
      private var m_mcKey:F_itemTip;
      
      private var m_btnZhanMopUp:F_button;
      
      private var m_btnMoMaMopUp:F_button;
      
      private var m_btnJianMopUp:F_button;
      
      private var m_mcMopUp:MopUpItem;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 2;
      
      private var m_pageSize:int = 5;
      
      private var m_btnList:Array = [];
      
      private var filter:Array = [new GlowFilter(16766720,0.4,10,10,6,1,true)];
      
      private var m_bottle:MovieClip;
      
      private var _propId:int;
      
      private var _rewardId:int;
      
      private var _rewardNums:int;
      
      public function PracticeTowerPanel()
      {
         super();
         this.layer = 5;
         this.isExclusive = true;
         exclusiveType = 2;
         this.getName();
         this.onOverConquer(null);
         this.reset();
         this.initEventListener();
      }
      
      private function getName() : void
      {
         var _loc4_:PropBaseData = null;
         _loc4_ = null;
         var _loc1_:Array = null;
         m_content = Global.g_ResourcesManager.getResForDisObj("FlaClassPracticeTower") as MovieClip;
         m_mcMopUp = new MopUpItem(m_content["fla_mcMopUp"]);
         m_mcMopUp.visible = false;
         m_mcJianzhongShowAnimation = m_content["fla_mcJianzhongShowAnimation"] as MovieClip;
         m_jianzhongGridVec = new Vector.<F_absGrid>();
         m_jianzhongGridVec.push(new F_absGrid(0,m_mcJianzhongShowAnimation["fla_mcJianzhongPanel"]["fla_mcGrid0"] as MovieClip));
         m_jianzhongGridVec.push(new F_absGrid(0,m_mcJianzhongShowAnimation["fla_mcJianzhongPanel"]["fla_mcGrid1"] as MovieClip));
         m_jianzhongGridVec.push(new F_absGrid(0,m_mcJianzhongShowAnimation["fla_mcJianzhongPanel"]["fla_mcGrid2"] as MovieClip));
         m_textJianzhongEnterCount = new F_label(m_mcJianzhongShowAnimation["fla_mcJianzhongPanel"]["fla_textJianzhongEnterCount"] as TextField);
         m_mcTowerShowAnimation = m_content["fla_mcTowerShowAnimation"] as MovieClip;
         this.m_mcTowerShowAnimation.addFrameScript(m_mcTowerShowAnimation.totalFrames - 1,onEnd);
         m_towerGridVec = new Vector.<F_absGrid>();
         m_towerGridVec.push(new F_absGrid(0,m_mcTowerShowAnimation["fla_mcThousandTowerPanel"]["fla_mcGrid0"] as MovieClip));
         m_towerGridVec.push(new F_absGrid(0,m_mcTowerShowAnimation["fla_mcThousandTowerPanel"]["fla_mcGrid1"] as MovieClip));
         m_towerGridVec.push(new F_absGrid(0,m_mcTowerShowAnimation["fla_mcThousandTowerPanel"]["fla_mcGrid2"] as MovieClip));
         _loc1_ = [12077,12209,12058];
         i = 0;
         while(i < 3)
         {
            _loc4_ = GameData.g_propList.getProp(_loc1_[i]);
            m_towerGridVec[i].addOrUpdateIcon(_loc4_);
            i = Number(i) + 1;
         }
         m_mcWeekShowAnimation = m_content["fla_mcWeekShowAnimation"] as MovieClip;
         this.m_mcWeekShowAnimation.addFrameScript(m_mcTowerShowAnimation.totalFrames - 1,onWeekEnd);
         m_weekGridVec = new Vector.<F_absGrid>();
         m_weekGridVec.push(new F_absGrid(0,m_mcWeekShowAnimation["fla_mcWeekAdventurePanel"]["fla_mcGrid0"] as MovieClip));
         m_weekGridVec.push(new F_absGrid(0,m_mcWeekShowAnimation["fla_mcWeekAdventurePanel"]["fla_mcGrid1"] as MovieClip));
         m_weekGridVec.push(new F_absGrid(0,m_mcWeekShowAnimation["fla_mcWeekAdventurePanel"]["fla_mcGrid2"] as MovieClip));
         _loc1_ = [6610001,6610006,6610007];
         i = 0;
         while(i < 3)
         {
            _loc4_ = GameData.g_propList.getProp(_loc1_[i]);
            m_weekGridVec[i].addOrUpdateIcon(_loc4_);
            i = Number(i) + 1;
         }
         m_mcConquerShowAnimation = m_content["fla_mcConquerShowAnimation"] as MovieClip;
         m_conquerGridVec = new Vector.<F_absGrid>();
         m_conquerGridVec.push(new F_absGrid(0,m_content["fla_mcConquerShowAnimation"]["fla_mcConquerPanel"]["fla_mcGrid0"] as MovieClip));
         m_conquerGridVec.push(new F_absGrid(1,m_content["fla_mcConquerShowAnimation"]["fla_mcConquerPanel"]["fla_mcGrid1"] as MovieClip));
         m_conquerGridVec.push(new F_absGrid(2,m_content["fla_mcConquerShowAnimation"]["fla_mcConquerPanel"]["fla_mcGrid2"] as MovieClip));
         m_textConquerEnterCount = new F_label(m_content["fla_mcConquerShowAnimation"]["fla_mcConquerPanel"]["fla_textConquerEnterCount"] as TextField);
         m_mcWolongShowAnimation = m_content["fla_mcWolongShowAnimation"] as MovieClip;
         m_wolongGridVec = new Vector.<F_absGrid>();
         m_wolongGridVec.push(new F_absGrid(0,m_content["fla_mcWolongShowAnimation"]["fla_mcWolongPanel"]["fla_mcGrid0"] as MovieClip));
         m_wolongGridVec.push(new F_absGrid(1,m_content["fla_mcWolongShowAnimation"]["fla_mcWolongPanel"]["fla_mcGrid1"] as MovieClip));
         m_wolongGridVec.push(new F_absGrid(2,m_content["fla_mcWolongShowAnimation"]["fla_mcWolongPanel"]["fla_mcGrid2"] as MovieClip));
         m_mcKey = new F_itemTip(m_content["fla_mcWolongShowAnimation"]["fla_mcWolongPanel"]["fla_mcKey"] as MovieClip);
         m_mcKey.tipContent = "开启重楼大门的神秘钥匙\n每次使用都会收到来自诸葛恪的大礼。";
         m_textWolongEnterCount = new F_label(m_content["fla_mcWolongShowAnimation"]["fla_mcWolongPanel"]["fla_textWolongEnterCount"] as TextField);
         m_mcSpeedShowAnimation = m_content["fla_mcSpeedShowAnimation"] as MovieClip;
         var _loc3_:MovieClip = m_mcSpeedShowAnimation["fla_mcSpeedPanel"] as MovieClip;
         m_speedGridVec = new Vector.<F_absGrid>();
         m_speedGridVec.push(new F_absGrid(0,_loc3_["fla_mcGrid0"] as MovieClip));
         m_speedGridVec.push(new F_absGrid(1,_loc3_["fla_mcGrid1"] as MovieClip));
         m_speedGridVec.push(new F_absGrid(2,_loc3_["fla_mcGrid2"] as MovieClip));
         m_textSpeedEnterCount = new F_label(_loc3_["fla_textSpeedEnterCount"] as TextField);
         m_mcPrepareFightShowAnimation = m_content["fla_mcPrepareFightShowAnimation"] as MovieClip;
         var _loc2_:MovieClip = m_mcPrepareFightShowAnimation["fla_mcPrepareFightPanel"] as MovieClip;
         m_prepareFightGridVec = new Vector.<F_absGrid>();
         m_prepareFightGridVec.push(new F_absGrid(0,_loc2_["fla_mcGrid0"] as MovieClip));
         m_prepareFightGridVec.push(new F_absGrid(1,_loc2_["fla_mcGrid1"] as MovieClip));
         m_prepareFightGridVec.push(new F_absGrid(2,_loc2_["fla_mcGrid2"] as MovieClip));
         m_textPrepareFightEnterCount = new F_label(_loc2_["fla_textPrepareFightEnterCount"] as TextField);
         m_btnWolong = new F_button(m_content["fla_btnWolong"] as SimpleButton);
         m_btnConquer = new F_button(m_content["fla_btnConquer"] as SimpleButton);
         m_btnSpeed = new F_button(m_content["fla_btnSpeed"] as SimpleButton);
         m_btnPrepareFight = new F_button(m_content["fla_btnPrepareFight"] as SimpleButton);
         m_btnJianzhong = new F_button(m_content["fla_btnJianzhong"] as SimpleButton);
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnTower = new F_button(m_content["fla_btnTower"] as SimpleButton);
         m_btnWeek = new F_button(m_content["fla_btnWeek"] as SimpleButton);
         m_btnList.push(m_btnConquer);
         m_btnList.push(m_btnTower);
         m_btnList.push(m_btnPrepareFight);
         m_btnList.push(m_btnSpeed);
         m_btnList.push(m_btnJianzhong);
         m_btnList.push(m_btnWolong);
         m_btnList.push(m_btnWeek);
         CatchCatModule.getInstance().pushMovieClip(17,m_content["fla_mcCatchCatFlag"]);
         CatchCatModule.getInstance().pushMovieClip(56,m_content["fla_mcCatchCatZhanghezhuazi"]);
         m_btnZhanMopUp = new F_button(m_mcConquerShowAnimation["fla_mcConquerPanel"]["fla_btnMopUp"] as SimpleButton);
         m_btnMoMaMopUp = new F_button(_loc2_["fla_btnMopUp"] as SimpleButton);
         m_btnJianMopUp = new F_button(m_mcJianzhongShowAnimation["fla_mcJianzhongPanel"]["fla_btnMopUp"] as SimpleButton);
         var _loc5_:MovieClip = m_content["fla_mcPage"];
         m_btnPrePage = _loc5_["fla_btnPrePage"];
         m_btnNextPage = _loc5_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc5_["fla_textPageNum"];
         m_txtPageNum.text = "1/2";
         m_bottle = m_content["fla_button1"];
         m_bottle.visible = false;
         m_bottle.addEventListener("click",onBottleClick);
         m_bottle.addEventListener("mouseOver",onMouseOver);
         m_bottle.addEventListener("mouseOut",onMouseOut);
         this.addChild(m_content);
      }
      
      private function onBottleClick(param1:MouseEvent) : void
      {
         DrigBottleControl.getInstance().openPanel(5,1,_propId,_rewardId,_rewardNums);
      }
      
      public function updateBottle(param1:Array) : void
      {
         m_bottle.visible = param1[2] == 0;
         _propId = param1[3];
         _rewardId = param1[4];
         _rewardNums = param1[5];
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            visibleAll();
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            this.visibleAll();
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      public function refreshView() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         var _loc1_:int = _loc2_ + this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_btnList.length)
         {
            (this.m_btnList[_loc3_] as F_button).visible = _loc3_ >= _loc2_ && _loc3_ < _loc1_;
            _loc3_++;
         }
      }
      
      public function reset() : void
      {
         this.resetLeftTimes();
         this.resetButtonEnable();
         this.refreshPage();
      }
      
      public function resetLeftTimes() : void
      {
         m_textWolongEnterCount.text = "x" + NewTowerControl.getInstance().funcData.keyNum;
         this.setInformation(601011,this.m_wolongGridVec,null);
         this.setInformation(900001,this.m_conquerGridVec,this.m_textConquerEnterCount);
         this.setInformation(RoomControl.getInstance().stateData.getSpecialPassId(700001),this.m_speedGridVec,this.m_textSpeedEnterCount);
         this.setInformation(730002,this.m_jianzhongGridVec,this.m_textJianzhongEnterCount);
         this.setInformation(RoomControl.getInstance().stateData.getSpecialPassId(710001),this.m_prepareFightGridVec,this.m_textPrepareFightEnterCount);
      }
      
      public function resetButtonEnable() : void
      {
         var _loc1_:int = int(GameData.me.maxSoulLevel);
         if(_loc1_ < 20)
         {
            m_btnConquer.appGrey(true,false);
         }
         else
         {
            m_btnConquer.appGrey(false,false);
         }
         if(_loc1_ < 30)
         {
            m_btnWolong.appGrey(true,false);
         }
         else
         {
            m_btnWolong.appGrey(false,false);
         }
         if(_loc1_ < 50)
         {
            m_btnPrepareFight.appGrey(true,false);
         }
         else
         {
            m_btnPrepareFight.appGrey(false,false);
         }
         if(_loc1_ < 70)
         {
            m_btnSpeed.appGrey(true,false);
         }
         else
         {
            m_btnSpeed.appGrey(false,false);
         }
      }
      
      private function getLeftTime(param1:int) : int
      {
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc4_:PassData = GameData.g_passKeyBox.getValue(param1);
         var _loc3_:int = _loc4_.cycleCount - _loc2_;
         if(param1 == 910001 && (GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3))
         {
            _loc3_ += 1;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         return _loc3_;
      }
      
      private function setInformation(param1:int, param2:Vector.<F_absGrid>, param3:F_label) : void
      {
         var _loc8_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc4_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc9_:PassData = GameData.g_passKeyBox.getValue(param1);
         var _loc5_:Array = _loc9_.showRewardItem.split(",");
         _loc8_ = 0;
         while(_loc8_ < 3)
         {
            _loc10_ = GameData.g_propList.getProp(int(_loc5_[_loc8_]));
            param2[_loc8_].addOrUpdateIcon(_loc10_);
            _loc8_++;
         }
         if(int(param1 / 100000) == 7)
         {
            _loc7_ = AdventureModel.getInstance().getDataById(param1).countList;
            if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
            {
               _loc6_ = _loc7_[0] + _loc7_[1] - _loc4_;
            }
            else
            {
               _loc6_ = _loc7_[0] - _loc4_;
            }
         }
         else
         {
            _loc6_ = _loc9_.cycleCount - _loc4_;
         }
         if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         if(param3)
         {
            param3.text = _loc6_.toString();
         }
         if(param1 == 900001)
         {
            param3.text = StringUtil.format("普通模式：{0}，精英模式：{1}",_loc6_,getLeftTime(910001));
         }
      }
      
      public function initEventListener() : void
      {
         this.m_btnClose.addEventListener("click",onBack);
         this.m_btnConquer.addEventListener("mouseOver",onOverConquer);
         this.m_btnWolong.addEventListener("mouseOver",onOverWolong);
         this.m_btnSpeed.addEventListener("mouseOver",onOverSpeed);
         this.m_btnPrepareFight.addEventListener("mouseOver",onOverPrepareFight);
         this.m_btnJianzhong.addEventListener("mouseOver",onOverJianzhong);
         this.m_btnConquer.addEventListener("click",onConquerStart);
         this.m_btnJianzhong.addEventListener("click",onJianzhongStart);
         this.m_btnWolong.addEventListener("click",onWolongStart);
         this.m_btnSpeed.addEventListener("click",onSpeedStart);
         this.m_btnPrepareFight.addEventListener("click",onPrepareFightStart);
         this.m_btnZhanMopUp.addEventListener("click",clickZhanMopUp);
         this.m_btnMoMaMopUp.addEventListener("click",clickMoMaMopUp);
         this.m_btnJianMopUp.addEventListener("click",clickJianMopUp);
         this.m_btnTower.addEventListener("click",onTowerStart);
         this.m_btnTower.addEventListener("mouseOver",onOverThousandTower);
         this.m_btnWeek.addEventListener("click",onWeekStart);
         this.m_btnWeek.addEventListener("mouseOver",onOverWeek);
      }
      
      private function clickZhanMopUp(param1:MouseEvent) : void
      {
         this.m_mcMopUp.setData(1,0);
         this.m_mcMopUp.visible = true;
      }
      
      private function clickMoMaMopUp(param1:MouseEvent) : void
      {
         if(!PracticeTowerControl.getInstance().checkLvEnable(710001))
         {
            return;
         }
         var _loc2_:int = RoomControl.getInstance().stateData.getSpecialPassId(710001);
         this.m_mcMopUp.setData(0,_loc2_);
         this.m_mcMopUp.visible = true;
      }
      
      private function clickJianMopUp(param1:MouseEvent) : void
      {
         if(!PracticeTowerControl.getInstance().checkLvEnable(730002))
         {
            return;
         }
         this.m_mcMopUp.setData(0,730002);
         this.m_mcMopUp.visible = true;
      }
      
      private function onJianzhongStart(param1:MouseEvent) : void
      {
         PracticeTowerControl.getInstance().onOpenJianzhong();
      }
      
      private function onTowerStart(param1:MouseEvent) : void
      {
         ThousandTowerControl.getInstance().openThousandTower();
      }
      
      private function onWeekStart(param1:MouseEvent) : void
      {
         WeekAdventureControl.getInstance().openPanel();
      }
      
      private function visibleAll() : void
      {
         this.m_btnPrepareFight.selected = false;
         this.m_btnWolong.selected = false;
         this.m_btnConquer.selected = false;
         this.m_btnSpeed.selected = false;
         this.m_btnJianzhong.selected = false;
         this.m_btnTower.selected = false;
         this.m_btnWeek.selected = false;
         this.m_mcPrepareFightShowAnimation.visible = false;
         this.m_mcConquerShowAnimation.visible = false;
         this.m_mcWolongShowAnimation.visible = false;
         this.m_mcSpeedShowAnimation.visible = false;
         this.m_mcJianzhongShowAnimation.visible = false;
         this.m_mcTowerShowAnimation.visible = false;
         this.m_mcWeekShowAnimation.visible = false;
      }
      
      private function onOverJianzhong(param1:MouseEvent) : void
      {
         if(this.m_btnJianzhong.selected == true)
         {
            return;
         }
         visibleAll();
         this.m_btnJianzhong.selected = true;
         this.m_mcJianzhongShowAnimation.visible = true;
         this.m_mcJianzhongShowAnimation.gotoAndPlay(1);
      }
      
      private function onOverThousandTower(param1:MouseEvent) : void
      {
         if(this.m_btnTower.selected == true)
         {
            return;
         }
         visibleAll();
         this.m_btnTower.selected = true;
         this.m_mcTowerShowAnimation.visible = true;
         this.m_mcTowerShowAnimation.gotoAndPlay(1);
      }
      
      private function onOverWeek(param1:MouseEvent) : void
      {
         if(this.m_btnWeek.selected == true)
         {
            return;
         }
         visibleAll();
         this.m_btnWeek.selected = true;
         this.m_mcWeekShowAnimation.visible = true;
         this.m_mcWeekShowAnimation.gotoAndPlay(1);
      }
      
      private function onEnd() : void
      {
         m_mcTowerShowAnimation.stop();
      }
      
      private function onWeekEnd() : void
      {
         m_mcWeekShowAnimation.stop();
      }
      
      private function onBack(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event("BACK"));
      }
      
      private function onOverPrepareFight(param1:MouseEvent) : void
      {
         if(this.m_btnPrepareFight.selected == true)
         {
            return;
         }
         visibleAll();
         this.m_btnPrepareFight.selected = true;
         this.m_mcPrepareFightShowAnimation.visible = true;
         this.m_mcPrepareFightShowAnimation.gotoAndPlay(1);
      }
      
      private function onOverConquer(param1:MouseEvent) : void
      {
         if(this.m_btnConquer.selected == true)
         {
            return;
         }
         visibleAll();
         this.m_btnConquer.selected = true;
         this.m_mcConquerShowAnimation.visible = true;
         this.m_mcConquerShowAnimation.gotoAndPlay(1);
      }
      
      private function onOverWolong(param1:MouseEvent) : void
      {
         if(this.m_btnWolong.selected == true)
         {
            return;
         }
         visibleAll();
         this.m_btnWolong.selected = true;
         this.m_mcWolongShowAnimation.visible = true;
         this.m_mcWolongShowAnimation.gotoAndPlay(1);
      }
      
      private function onOverSpeed(param1:MouseEvent) : void
      {
         if(this.m_btnSpeed.selected)
         {
            return;
         }
         visibleAll();
         this.m_btnSpeed.selected = true;
         this.m_mcSpeedShowAnimation.visible = true;
         this.m_mcSpeedShowAnimation.gotoAndPlay(1);
      }
      
      private function onConquerStart(param1:MouseEvent) : void
      {
         PracticeTowerControl.getInstance().onOpenConquer();
      }
      
      private function onWolongStart(param1:MouseEvent) : void
      {
         PracticeTowerControl.getInstance().onOpenWolong();
      }
      
      private function onSpeedStart(param1:MouseEvent) : void
      {
         PracticeTowerControl.getInstance().onOpenSpeed();
      }
      
      private function onPrepareFightStart(param1:MouseEvent) : void
      {
         PracticeTowerControl.getInstance().openPrepareFight();
      }
      
      public function openWolong() : void
      {
         onWolongStart(new MouseEvent("click"));
      }
      
      public function openGou() : void
      {
         onConquerStart(new MouseEvent("click"));
      }
      
      public function hideSweepPanel() : void
      {
         this.m_mcMopUp.visible = false;
         this.resetLeftTimes();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_bottle.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_bottle.filters = null;
      }
   }
}

