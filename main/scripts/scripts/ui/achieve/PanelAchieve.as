package ui.achieve
{
   import cfg.Global;
   import control.AchieveControl;
   import control.catchCat.CatchCatModule;
   import data.GameData;
   import data.achieveData.AchieveDataModel;
   import data.achieveData.AchievePassData;
   import data.medal.MedalData;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import net.protocol.achieve.Send;
   import ui.WindowNotClose;
   import ui.achieve.base.AchieveMedal;
   import ui.achieve.base.AchievePassPanel;
   import ui.achieve.base.AchievePassRender;
   import ui.vip.DisplayObjectWithScrollBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.scrollBar.F_scrollBar;
   import uiComponent.text.F_label;
   import wx.collections.ArrayCollection;
   import wx.component.DataGroup;
   import wx.events.ItemClickEvent;
   
   public class PanelAchieve extends WindowNotClose
   {
      
      private static const Medal:String = "AchieveMedal";
      
      private static const Pass:String = "AchievePass";
      
      private var m_backGround:MovieClip;
      
      private var m_backPass:MovieClip;
      
      private var m_backMedal:MovieClip;
      
      private var m_curMedalType:int;
      
      private var m_closeBtn:F_button;
      
      private var m_passBtn:F_button;
      
      private var m_medalBtn:F_button;
      
      private var m_activityBtn:F_button;
      
      private var m_description:F_label;
      
      private var m_goldNum:F_label;
      
      private var m_coinNum:F_label;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_containBox:MovieClip;
      
      private var m_passDataGroup:DataGroup;
      
      private var m_achievePass:Vector.<AchievePassRender>;
      
      private var m_passPropList:Vector.<AchievePassData>;
      
      private var m_achieveMedal:Vector.<AchieveMedal>;
      
      private var m_achieveMedalPropDic:Dictionary;
      
      private var m_medalPropList:Vector.<MedalData>;
      
      private var m_curMedalList:Vector.<AchieveMedal>;
      
      private var m_curMedalPropList:Vector.<MedalData>;
      
      private var m_isDataChanged:Boolean;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_passPanel:AchievePassPanel;
      
      private var m_scrollBarLink:DisplayObjectWithScrollBar;
      
      private var m_gold:F_absGrid;
      
      private var m_coin:F_absGrid;
      
      private var m_awards:Array;
      
      private var m_award0:F_absGrid;
      
      private var m_award1:F_absGrid;
      
      private var m_award2:F_absGrid;
      
      private var m_award3:F_absGrid;
      
      private var m_award4:F_absGrid;
      
      private var m_award5:F_absGrid;
      
      private var m_page:F_label;
      
      private var m_back:F_button;
      
      private var m_fwd:F_button;
      
      private var m_propData:PropBaseData;
      
      private var m_pas:MovieClip;
      
      private var m_act:PanelActivity;
      
      private var m_med:PanelMedal;
      
      private var m_which:int;
      
      private var m_btnBack:F_button;
      
      private var m_mcBack:PanelBack;
      
      private var m_mcRed:MovieClip;
      
      private var showPage:Array = [1];
      
      public function PanelAchieve()
      {
         super();
         initUI();
      }
      
      public function openInit(param1:int) : void
      {
         m_which = param1;
         Send.getRemainTime();
         Send.getActList();
         Send.getMedList();
         initListerner();
         m_med.visible = false;
         m_med.lighting = false;
         m_act.visible = true;
         m_mcBack.visible = false;
         m_pas.visible = false;
         this.m_passBtn.selected = false;
         this.m_activityBtn.selected = true;
         this.m_medalBtn.selected = false;
         m_btnBack.selected = false;
         if(m_which == 1)
         {
            m_med.visible = true;
            m_med.lighting = true;
            m_act.visible = false;
            m_mcBack.visible = false;
            this.m_activityBtn.selected = false;
            this.m_medalBtn.selected = true;
            m_btnBack.selected = false;
            m_which = 0;
         }
         if(m_which == 2)
         {
            m_act.resetType(2);
         }
         else
         {
            m_act.resetType(1);
         }
         if(AchieveControl.getInstance().openPage == 3)
         {
            this.onBackBtnClick(null);
            AchieveControl.getInstance().openPage = 0;
         }
      }
      
      public function resetActivityType(param1:int) : void
      {
         if(!m_act)
         {
            return;
         }
         if(param1 == 2)
         {
            m_act.resetType(2);
         }
         else
         {
            m_act.resetType(1);
         }
      }
      
      private function initUI() : void
      {
         m_backPass = Global.g_ResourcesManager.getResForDisObj("SJ_AchieveMain") as MovieClip;
         addElement(m_backPass);
         this.m_pas = m_backPass["fla_mcPas"] as MovieClip;
         this.m_act = new PanelActivity(m_backPass["fla_mcAct"]);
         this.m_med = new PanelMedal(m_backPass["fla_mcMed"]);
         CatchCatModule.getInstance().pushMovieClip(14,m_backPass["fla_mcAct"]["fla_mcCatchCatFish"]);
         this.m_description = new F_label(this.m_pas["fla_textDesc"]);
         this.m_closeBtn = new F_button(m_backPass["fla_btnClose"]);
         this.m_goldNum = new F_label(this.m_backPass["fla_textGold"]);
         this.m_coinNum = new F_label(this.m_backPass["fla_textCoin"]);
         this.m_back = new F_button(this.m_pas["fla_btnBack"]);
         this.m_fwd = new F_button(this.m_pas["fla_btnFwd"]);
         this.m_page = new F_label(this.m_pas["fla_textPage"]);
         this.m_passBtn = new F_button(this.m_backPass["fla_btnPass"]);
         this.m_activityBtn = new F_button(this.m_backPass["fla_btnAct"]);
         this.m_medalBtn = new F_button(this.m_backPass["fla_btnMed"]);
         m_btnBack = new F_button(this.m_backPass["fla_btnBack"]);
         m_btnBack.visible = false;
         m_mcBack = new PanelBack(m_backPass["fla_mcBack"]);
         m_mcRed = m_backPass["fla_mcRed"];
         this.m_back.visible = false;
         this.m_fwd.visible = false;
         this.m_page.visible = false;
         this.m_gold = new F_absGrid(0,m_backPass["fla_mcGold"]);
         this.m_coin = new F_absGrid(0,m_backPass["fla_mcCoin"]);
         this.m_gold.visible = false;
         this.m_coin.visible = false;
         this.m_award0 = new F_absGrid(0,m_pas["fla_mcAward0"]);
         this.m_award1 = new F_absGrid(1,m_pas["fla_mcAward1"]);
         this.m_award2 = new F_absGrid(2,m_pas["fla_mcAward2"]);
         this.m_award3 = new F_absGrid(3,m_pas["fla_mcAward3"]);
         this.m_award4 = new F_absGrid(4,m_pas["fla_mcAward4"]);
         this.m_award5 = new F_absGrid(5,m_pas["fla_mcAward5"]);
         m_awards = [];
         m_awards.push(this.m_award0);
         m_awards.push(this.m_award1);
         m_awards.push(this.m_award2);
         m_awards.push(this.m_award3);
         m_awards.push(this.m_award4);
         m_awards.push(this.m_award5);
         this.m_award0.visible = false;
         this.m_award1.visible = false;
         this.m_award2.visible = false;
         this.m_award3.visible = false;
         this.m_award4.visible = false;
         this.m_award5.visible = false;
         m_propData = NewPropDataList.g_propList.getProp(6);
         m_gold.addOrUpdateIcon(this.m_propData);
         m_coin.addOrUpdateIcon(this.m_propData);
         m_achieveMedalPropDic = new Dictionary();
         m_curMedalPropList = new Vector.<MedalData>();
         initPass();
         Global.g_LocalEvents.addEventListener("ACHIEVE_GET_REMAIN_TIME",updatePassList);
         m_med.visible = false;
         m_med.lighting = false;
         m_act.visible = true;
         m_pas.visible = false;
         m_mcBack.visible = false;
         this.m_activityBtn.selected = true;
         this.m_medalBtn.selected = false;
         m_btnBack.selected = false;
         if(m_which == 1)
         {
            m_med.visible = true;
            m_med.lighting = true;
            m_act.visible = false;
            m_mcBack.visible = false;
            this.m_activityBtn.selected = false;
            this.m_medalBtn.selected = true;
            m_btnBack.selected = false;
            m_which = 0;
         }
      }
      
      private function initListerner() : void
      {
         m_closeBtn.addDisObjectEventListener("click",onCloseBtnClick);
         m_passBtn.addDisObjectEventListener("click",onPassBtnClick);
         m_activityBtn.addDisObjectEventListener("click",onActivityBtnClick);
         m_medalBtn.addDisObjectEventListener("click",onMedalBtnClick);
         m_btnBack.addDisObjectEventListener("click",onBackBtnClick);
      }
      
      private function removeListerner() : void
      {
         m_closeBtn.addDisObjectEventListener("click",onCloseBtnClick);
         m_passBtn.removeDisObjectEventListener("click",onPassBtnClick);
         m_activityBtn.removeDisObjectEventListener("click",onActivityBtnClick);
         m_medalBtn.removeDisObjectEventListener("click",onMedalBtnClick);
         m_btnBack.removeDisObjectEventListener("click",onBackBtnClick);
      }
      
      private function onPassBtnClick(param1:MouseEvent) : void
      {
         this.m_passBtn.selected = true;
         this.m_activityBtn.selected = false;
         this.m_medalBtn.selected = false;
         m_btnBack.selected = false;
         m_med.visible = false;
         m_act.visible = false;
         m_pas.visible = true;
         m_mcBack.visible = false;
      }
      
      private function onActivityBtnClick(param1:MouseEvent) : void
      {
         this.m_passBtn.selected = false;
         this.m_activityBtn.selected = true;
         this.m_medalBtn.selected = false;
         m_btnBack.selected = false;
         m_med.visible = false;
         m_act.visible = true;
         m_pas.visible = false;
         m_mcBack.visible = false;
      }
      
      private function onMedalBtnClick(param1:MouseEvent) : void
      {
         this.m_passBtn.selected = false;
         this.m_activityBtn.selected = false;
         this.m_medalBtn.selected = true;
         m_btnBack.selected = false;
         m_med.visible = true;
         m_act.visible = false;
         m_pas.visible = false;
         m_mcBack.visible = false;
      }
      
      private function onBackBtnClick(param1:MouseEvent) : void
      {
         m_mcRed.visible = false;
         this.m_passBtn.selected = false;
         this.m_activityBtn.selected = false;
         this.m_medalBtn.selected = false;
         m_btnBack.selected = true;
         m_med.visible = false;
         m_act.visible = false;
         m_pas.visible = false;
         m_mcBack.visible = true;
         showPage.push(3);
      }
      
      private function initPass() : void
      {
         m_passPanel = new AchievePassPanel(m_pas["fla_mcOutputLayer"],m_pas["fla_mcScroll"]);
         m_passPanel.visible = true;
         m_passPanel.itemRenderer = new AchievePassRender();
         m_passPanel.addEventListener("itemClick",onPassRenderClickHandler);
      }
      
      public function updatePassList(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         m_mcRed.visible = false;
         if(AchieveControl.getInstance().red && showPage.indexOf(3) == -1)
         {
         }
         m_passPropList = AchieveDataModel.getInstance().getPassList();
         m_dataProvider = new ArrayCollection();
         _loc2_ = 0;
         while(_loc2_ < m_passPropList.length)
         {
            m_passPropList[_loc2_].isSelected = false;
            m_dataProvider.addItem(m_passPropList[_loc2_]);
            _loc2_++;
         }
         m_passPanel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
         m_description.text = m_dataProvider[0].desc;
         m_goldNum.text = m_dataProvider[0].exp.toString();
         m_coinNum.text = m_dataProvider[0].money.toString();
         if(m_dataProvider[0].exp <= 0)
         {
            m_gold.visible = false;
         }
         else
         {
            m_gold.visible = true;
         }
         if(m_dataProvider[0].money <= 0)
         {
            m_coin.visible = false;
         }
         else
         {
            m_coin.visible = true;
         }
         var _loc5_:AchievePassData = m_passPropList[0];
         m_description.text = _loc5_.desc;
         _loc3_ = 0;
         while(_loc3_ < _loc5_.award.length)
         {
            _loc4_ = GameData.g_propList.getProp(_loc5_.award[_loc3_][0]);
            if(_loc4_ == null)
            {
               break;
            }
            _loc4_.curHeapNum = _loc5_.award[_loc3_][1];
            if(_loc4_.ItemKind2 == 16)
            {
               _loc4_.soulBallSkillArr[1] = getSkillId(_loc4_.itemId);
               _loc4_.soulBallLv = 1;
            }
            m_awards[_loc3_].addOrUpdateIcon(_loc4_,1,false);
            m_awards[_loc3_].visible = true;
            _loc3_++;
         }
      }
      
      private function getSkillId(param1:int) : int
      {
         return int((param1 - 9000) * 10000 + 201);
      }
      
      public function updateMedalList() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:* = undefined;
         m_medalPropList = AchieveDataModel.getInstance().getMedalList();
         var _loc3_:Boolean = true;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            if(m_medalPropList.length > _loc1_)
            {
               m_achieveMedal[_loc1_].updateMedalInfo(m_medalPropList[_loc1_]);
            }
            if(_loc3_)
            {
               _loc3_ = false;
               m_achieveMedal[_loc1_].dispatchEvent(new MouseEvent("click"));
            }
            _loc1_++;
         }
         _loc2_ = int(m_medalPropList[0].type);
         m_medalPropList.sort(sortFunction);
         _loc1_ = 0;
         while(_loc1_ < m_medalPropList.length)
         {
            if(m_medalPropList[_loc1_].type != _loc2_)
            {
            }
            _loc1_++;
         }
      }
      
      private function sortFunction(param1:MedalData, param2:MedalData) : int
      {
         if(param1.type < param2.type)
         {
            return -1;
         }
         if(param1.type > param2.type)
         {
            return 1;
         }
         return 0;
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         AchieveControl.getInstance().closePanel();
      }
      
      private function onPassRenderClickHandler(param1:ItemClickEvent) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:AchievePassData = param1.item as AchievePassData;
         this.m_award0.visible = false;
         this.m_award1.visible = false;
         this.m_award2.visible = false;
         this.m_award3.visible = false;
         this.m_award4.visible = false;
         this.m_award5.visible = false;
         m_description.text = _loc5_.desc;
         m_goldNum.text = _loc5_.exp.toString();
         m_coinNum.text = _loc5_.money.toString();
         if(_loc5_.exp <= 0)
         {
            m_gold.visible = false;
         }
         else
         {
            m_gold.visible = true;
         }
         if(_loc5_.money <= 0)
         {
            m_coin.visible = false;
         }
         else
         {
            m_coin.visible = true;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc5_.award.length)
         {
            _loc4_ = GameData.g_propList.getProp(_loc5_.award[_loc3_][0]);
            if(_loc4_ == null)
            {
               break;
            }
            _loc4_.curHeapNum = _loc5_.award[_loc3_][1];
            if(_loc4_.ItemKind2 == 16)
            {
               _loc4_.soulBallSkillArr[1] = getSkillId(_loc4_.itemId);
               _loc4_.soulBallLv = 1;
            }
            m_awards[_loc3_].addOrUpdateIcon(_loc4_,1,false);
            m_awards[_loc3_].visible = true;
            _loc3_++;
         }
         m_dataProvider = new ArrayCollection();
         _loc2_ = 0;
         while(_loc2_ < m_passPropList.length)
         {
            if(_loc2_ == param1.index - 1)
            {
               m_passPropList[_loc2_].isSelected = true;
            }
            else
            {
               m_passPropList[_loc2_].isSelected = false;
            }
            m_dataProvider.addItem(m_passPropList[_loc2_]);
            _loc2_++;
         }
         m_passPanel.dataProvider = m_dataProvider;
         m_isDataChanged = true;
      }
      
      override public function hide() : void
      {
         super.hide();
         m_med.lighting = false;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
      
      public function updateBack() : void
      {
         m_mcBack.updateList();
      }
   }
}

