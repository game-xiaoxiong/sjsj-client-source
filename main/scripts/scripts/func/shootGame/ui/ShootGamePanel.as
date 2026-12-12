package func.shootGame.ui
{
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import func.mallActivity.MallMainViewControl;
   import func.shootGame.ShootGameControl;
   import func.shootGame.data.RewardRecord;
   import func.shootGame.data.ShootGameConfigData;
   import func.shootGame.data.ShootGameData;
   import render.role.PlayerFashion;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.messageWindow.chat.PanelDispMsg;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import wx.events.ItemClickEvent;
   
   public class ShootGamePanel extends CommonWindow
   {
      
      private var m_playerFashionContainer:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnCurrentRecord:F_button;
      
      private var m_btnBigRecord:F_button;
      
      private var m_btnShop:F_button;
      
      private var m_btnHelp:F_button;
      
      private var m_btnTen:F_button;
      
      protected var m_msg:PanelDispMsg;
      
      private var m_outLayer:MovieClip;
      
      private var m_scroll:MovieClip;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_headVec:Vector.<ShootGameHead>;
      
      private var m_rankVec:Vector.<ShootGameRank>;
      
      private var m_funcData:ShootGameData;
      
      private var m_mcNoWinner:MovieClip;
      
      private var m_txtGoldPool:F_label;
      
      private var m_txtCost:F_label;
      
      private var m_txtWinnerGoldPool:F_label;
      
      private var m_txtFreeTime:F_label;
      
      private var m_txtScoreTime:F_label;
      
      private var m_txtPlayerName:TextField;
      
      private var m_txtTotalGoldPool:F_label;
      
      private var m_txtDate:TextField;
      
      private var m_preBtn:SimpleButton;
      
      private var m_nextBtn:SimpleButton;
      
      private var cur:int = 0;
      
      private var m_mc1:MovieClip;
      
      private var m_change:Boolean = false;
      
      private var m_alert:Boolean = false;
      
      public function ShootGamePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         super.abs_initChildrenName();
         m_funcData = ShootGameControl.getInstance().funcData;
         m_mc1 = m_mainView["fla_mc1"];
         m_mc1.gotoAndStop(cur + 1);
         m_mc1.visible = false;
         m_txtPlayerName = m_mainView["fla_txtPlayerName"];
         m_txtPlayerName.text = "";
         m_mcNoWinner = m_mainView["fla_mcNoWinner"];
         m_outLayer = m_mainView["fla_mcOutputLayer"] as MovieClip;
         m_outLayer.visible = false;
         m_playerFashionContainer = m_mainView["fla_mcFashionHolder"]["fla_mcPlayerHeadHolder"];
         m_playerFashion = new PlayerFashion();
         m_playerFashionContainer.addChild(m_playerFashion);
         m_scroll = m_mainView["fla_mcScroll"];
         m_scroll.visible = false;
         m_msg = new PanelDispMsg(m_outLayer,m_scroll);
         m_msg.initParams(215,124,195);
         m_msg.visible = true;
         m_headVec = new Vector.<ShootGameHead>();
         _loc5_ = 1;
         while(_loc5_ <= 12)
         {
            m_headVec.push(new ShootGameHead(m_mainView["fla_mcHead" + _loc5_],this,_loc5_));
            _loc5_++;
         }
         m_gridVec = new Vector.<F_absGrid>();
         _loc6_ = 1;
         while(_loc6_ <= 8)
         {
            m_gridVec.push(new F_absGrid(_loc6_,m_mainView["fla_mcGrid" + _loc6_]));
            _loc6_++;
         }
         m_rankVec = new Vector.<ShootGameRank>();
         _loc7_ = 0;
         while(_loc7_ < 9)
         {
            m_rankVec.push(new ShootGameRank(m_mainView["fla_mcRankItem" + _loc7_]));
            _loc7_++;
         }
         m_txtFreeTime = new F_label(m_mainView["fla_txtFree"]);
         m_txtScoreTime = new F_label(m_mainView["fla_txtScore"]);
         m_txtGoldPool = new F_label(m_mainView["fla_txtGoldPool"]);
         m_txtCost = new F_label(m_mainView["fla_txtCost"]);
         m_txtWinnerGoldPool = new F_label(m_mainView["fla_txtWinnerGoldPool"]);
         m_txtTotalGoldPool = new F_label(m_mainView["fla_txtTotalGoldPool"]);
         m_btnBigRecord = new F_button(m_mainView["fla_btnBig"]);
         m_btnBigRecord.visible = false;
         m_btnCurrentRecord = new F_button(m_mainView["fla_btnRecord"]);
         m_btnCurrentRecord.visible = false;
         m_btnShop = new F_button(m_mainView["fla_btnShop"]);
         m_btnHelp = new F_button(m_mainView["fla_btnHelp"]);
         m_btnTen = new F_button(m_mainView["fla_btnTen"]);
         m_btnShop.addEventListener("click",openShop);
         m_btnHelp.addEventListener("click",openHelp);
         m_btnTen.addEventListener("click",openTen);
         m_tabBar = new F_tabBar();
         m_tabBar.pushButton(m_btnCurrentRecord);
         m_tabBar.pushButton(m_btnBigRecord);
         m_tabBar.addClickListener(onMouseClick);
         m_tabBar.setSelectIndexWithoutDispatchEvent(1);
         m_preBtn = m_mainView["fla_btnPre"];
         m_nextBtn = m_mainView["fla_btnNext"];
         m_preBtn.addEventListener("click",onPre);
         m_nextBtn.addEventListener("click",onNext);
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(38);
         var _loc8_:String = _loc1_["Param1"];
         var _loc4_:Array = _loc8_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtDate = m_mainView["fla_txtDate"];
         m_txtDate.text = _loc2_[0] + "." + _loc2_[1] + "\n~\n" + _loc3_[0] + "." + _loc3_[1];
      }
      
      private function onPre(param1:MouseEvent) : void
      {
         if(cur > 0)
         {
            cur = cur - 1;
            m_mc1.gotoAndStop(cur + 1);
            m_playerFashion.reset(m_funcData.firstBigRewardArr[cur].playerData);
            m_txtPlayerName.text = m_funcData.firstBigRewardArr[cur].name;
         }
      }
      
      private function onNext(param1:MouseEvent) : void
      {
         if(cur < 2 && m_funcData.firstBigRewardArr[cur + 1])
         {
            cur = cur + 1;
            m_mc1.gotoAndStop(cur + 1);
            m_playerFashion.reset(m_funcData.firstBigRewardArr[cur].playerData);
            m_txtPlayerName.text = m_funcData.firstBigRewardArr[cur].name;
         }
      }
      
      private function openTen(param1:MouseEvent) : void
      {
         var _str1:String;
         var _prompt1:PromptMsgCanCallBack;
         var realToBuy:*;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var realRequest:*;
         var evt:MouseEvent = param1;
         if(m_funcData.myTicket < 10)
         {
            realToBuy = function():void
            {
               MallMainViewControl.getInstance().openMallMainView();
               ShootGameControl.getInstance().rewardList = [];
            };
            _str1 = "您的蹴鞠门票(金)数量不足10,每消费30元宝可获得1张门票哦~";
            _prompt1 = new PromptMsgCanCallBack(_str1,"温馨提示",4);
            _prompt1.yesLabel = "商城逛逛";
            _prompt1.noLabel = "取消";
            _prompt1.tipContent = "点击武魂头像消耗任意1张门票抽奖";
            _prompt1.yesCallBack = realToBuy;
            PromptWindowControl.getInstance().prompt(_prompt1);
         }
         else
         {
            realRequest = function():void
            {
               ShootGameControl.getInstance().requestType = 2;
               ShootGameControl.getInstance().shootWithTen(10);
            };
            if(!m_alert)
            {
               _str = "是否消耗蹴鞠门票(金)*10进行幸运十抽?";
               _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
               _prompt.yesLabel = "确认";
               _prompt.noLabel = "取消";
               _prompt.checkLabel = "本次登录不再提示";
               _prompt.checkBoxCallBack = onCheckBoxCallBack;
               _prompt.yesCallBack = realRequest;
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               ShootGameControl.getInstance().requestType = 2;
               ShootGameControl.getInstance().shootWithTen(10);
            }
         }
      }
      
      private function openShop(param1:MouseEvent) : void
      {
         ShootGameControl.getInstance().openShopPanel();
      }
      
      private function openHelp(param1:MouseEvent) : void
      {
         ShootGameControl.getInstance().openHelpPanel();
      }
      
      private function onMouseClick(param1:ItemClickEvent) : void
      {
         updateRewardRecord(param1.index);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ShootGame";
         mainViewClass = "ShootGame_Main_Panel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         triggerShowTalk(false);
         var _loc1_:MovieClip = ShootGameControl.getInstance().getAnimation("ShootGame_Animation_Talk");
         if(_loc1_.parent)
         {
            _loc1_.parent.removeChild(_loc1_);
         }
         m_change = false;
      }
      
      override public function hide() : void
      {
         super.hide();
         ShootGameControl.getInstance().rewardList = [];
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _rewardList:Array;
         var i:int;
         var _headIndex:int;
         var _list:Array;
         var z:int;
         var _arr:Array;
         var _playerData:PlayerData;
         var x:int;
         var _ret:int;
         var _itemId:int;
         super.updateWhenMainDataChange();
         m_preBtn.visible = false;
         m_nextBtn.visible = false;
         _rewardList = ShootGameControl.getInstance().rewardList;
         if(ShootGameControl.getInstance().requestType == 2)
         {
            if(_rewardList.length >= 10)
            {
               m_btnTen.addGrey(true);
               m_btnTen.enabled = false;
               setTimeout(function():void
               {
                  m_btnTen.addGrey(false);
                  m_btnTen.enabled = true;
                  ShootGameControl.getInstance().HIDE_MSG = false;
               },2000);
            }
         }
         else
         {
            m_btnTen.addGrey(false);
            m_btnTen.enabled = true;
            ShootGameControl.getInstance().HIDE_MSG = false;
         }
         m_txtFreeTime.text = m_funcData.freeTimeLeave.toString();
         m_txtScoreTime.text = m_funcData.myTicket.toString();
         m_txtGoldPool.text = m_funcData.trophyNum.toString();
         m_txtCost.text = m_funcData.spendMoney.toString();
         m_txtTotalGoldPool.text = m_funcData.totalTrophy.toString();
         updateRewardRecord(m_tabBar.selectIndex);
         i = 0;
         while(i < ShootGameControl.getInstance().currentHeadIndex.length)
         {
            _headIndex = ShootGameControl.getInstance().currentHeadIndex[i] - 1;
            m_headVec[_headIndex].recoverHead();
            i = i + 1;
         }
         _list = ShootGameControl.getInstance().rankList;
         if(_list.length != 0)
         {
            z = 0;
            while(z < _list.length - 1)
            {
               m_rankVec[z].update(_list[z + 1],z + 1);
               z = z + 1;
            }
            m_txtPlayerName.text = _list[0][0];
            m_txtWinnerGoldPool.text = _list[0][1];
            _arr = _list[0][2];
            _playerData = new PlayerData();
            x = 0;
            while(x < _arr.length)
            {
               _ret = int(_arr[x][0]);
               _itemId = int(_arr[x][1]);
               switch(_ret)
               {
                  case 6:
                     _playerData.sex = _itemId;
                     break;
                  case 21:
                     _playerData.suitHeadId = _itemId;
                     break;
                  case 41:
                     _playerData.suiteFace = _itemId;
                     break;
                  case 22:
                     _playerData.suitSoulId = _itemId;
                     break;
                  case 42:
                     _playerData.suiteTrousers = _itemId;
                     break;
                  case 43:
                     _playerData.suiteShoes = _itemId;
                     break;
                  case 23:
                     _playerData.suitWeaponId = _itemId;
                     break;
                  case 24:
                     _playerData.suitBackId = _itemId;
                     break;
                  case 44:
                     _playerData.suiteBackground = _itemId;
               }
               x = x + 1;
            }
            m_mcNoWinner.visible = false;
            m_playerFashion.visible = true;
            m_playerFashion.reset(_playerData);
         }
         else
         {
            z = 1;
            while(z < 9)
            {
               m_rankVec[z].update([],z + 1);
               z = z + 1;
            }
            m_txtPlayerName.text = "虚位以待";
            m_txtWinnerGoldPool.text = "???";
            m_mcNoWinner.visible = true;
            m_playerFashion.visible = false;
            m_playerFashion.reset(null);
         }
      }
      
      private function updateRewardRecord(param1:int = 1) : void
      {
         var _loc2_:Vector.<RewardRecord> = undefined;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = m_funcData.rewardRecordVec;
               break;
            case 1:
               _loc2_ = m_funcData.bigRewardVec;
         }
         m_msg.clearPanel();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:PropBaseData = null;
         super.updateWhenShow();
         m_change = true;
         _loc2_ = 0;
         while(_loc2_ < m_headVec.length)
         {
            m_headVec[_loc2_].abs_update();
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_gridVec.length)
         {
            _loc1_ = int(ShootGameConfigData.getInstance().uniqueArr[_loc3_]);
            _loc4_ = GameData.g_propList.getProp(_loc1_);
            if(_loc4_.ItemKind1 == 1 && _loc4_.ItemKind2 == 16)
            {
               _loc4_.quality = 4;
            }
            m_gridVec[_loc3_].addOrUpdateIcon(_loc4_);
            _loc3_++;
         }
         triggerShowTalk(true);
         ShootGameControl.getInstance().recoverAllHead();
      }
      
      private function triggerShowTalk(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = CommonUtils.getRandomInRange(3500,6000);
            DelayManage.getInstance().doDelay(_loc2_,showTalk);
         }
         else
         {
            DelayManage.getInstance().removeFunc(showTalk);
         }
      }
      
      private function showTalk() : void
      {
         var _loc1_:int = CommonUtils.getRandomInRange(0,ShootGameControl.getInstance().currentHeadIndex.length - 1);
         var _loc2_:int = int(ShootGameControl.getInstance().currentHeadIndex[_loc1_]);
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
   }
}

