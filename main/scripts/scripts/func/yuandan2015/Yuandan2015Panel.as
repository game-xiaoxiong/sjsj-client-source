package func.yuandan2015
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.mallActivity.MallMainViewControl;
   import func.rewardBubble.RewardBubbleControl;
   import ui.commonComponent.CommonMouseZoom;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class Yuandan2015Panel extends CommonWindow
   {
      
      private static var g_instance:Yuandan2015Panel;
      
      private var TOP_DESC:Array = ["","购买1个魂石彩蛋花费50      ，你拥有","购买1个惊喜彩蛋花费50      ，你拥有"];
      
      private var DESC_STR:Array = ["","\n1、购买1个魂石彩蛋需要50元宝 \n2、每砸够30个魂石彩蛋必出1颗七彩石，集齐4颗七彩石即可兑换星魂石，仅限兑换一次哦\n3、集齐不同的矿石可以兑换丰厚奖励\n概率：\n七彩石 2%\n萤光石 25%\n粗炭石 73%","\n1、购买1个惊喜彩蛋需要50元宝\n2、每砸够30个惊喜彩蛋必出1个机械国金币，集齐4个金币即可兑换极徐盛，仅限兑换一次哦\n3、集齐不同的机械国钱币可以兑换丰厚奖励\n概率：\n金币 2%\n银币 25%\n铜币 73%"];
      
      private var m_funcData:Yuandan2015Data;
      
      private var m_tabIndex:int = 1;
      
      private var m_txtCharged:F_label;
      
      private var m_txtNormalEd:F_label;
      
      private var m_txtGreatEd:F_label;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_btnMall:SimpleButton;
      
      private var m_txtCoinVec:Vector.<F_label>;
      
      private var m_txtNormalCur:F_label;
      
      private var m_txtGreatCur:F_label;
      
      private var m_btnCrackEgg:SimpleButton;
      
      private var m_exchangeItemVec:Vector.<Yuandan2015Item>;
      
      private var m_mcEggVec:Vector.<CommonMouseZoom>;
      
      private var m_mcChuizi:MovieClip;
      
      private var m_mcLvChuizi:MovieClip;
      
      private var m_txtConsume:F_label;
      
      private var m_txtBreakEgg:F_label;
      
      private var m_txtMyGold:F_label;
      
      private var m_mcExchange:MovieClip;
      
      private var m_mcOwn:MovieClip;
      
      private var m_mcTop:MovieClip;
      
      private var m_mcButtom:MovieClip;
      
      private var m_mcItemImg:MovieClip;
      
      private var m_btnBuyEgg:SimpleButton;
      
      private var m_txtTop:F_label;
      
      private var m_txtButtom:F_label;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_curEgg:MovieClip;
      
      public function Yuandan2015Panel(param1:MovieClip = null)
      {
         if(!g_instance)
         {
            super(param1);
            m_funcData = new Yuandan2015Data();
            return;
         }
         throw Error("单例");
      }
      
      public static function getInstance() : Yuandan2015Panel
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new Yuandan2015Panel();
         return g_instance;
      }
      
      public function get funcData() : Yuandan2015Data
      {
         return m_funcData;
      }
      
      public function getTabIndex() : int
      {
         return this.m_tabIndex;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:F_button = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.abs_initChildrenName();
         m_mcExchange = m_mainView["fla_mcExchange"];
         m_mcOwn = m_mainView["fla_mcOwn"];
         m_mcTop = m_mainView["fla_mcTop"];
         m_mcButtom = m_mainView["fla_mcButtom"];
         m_mcItemImg = m_mainView["fla_mcItemImg"];
         m_mcExchange.gotoAndStop(1);
         m_mcItemImg.gotoAndStop(1);
         m_mcOwn.gotoAndStop(1);
         m_txtTop = new F_label(m_mcTop["fla_txtTop"]);
         m_txtButtom = new F_label(m_mcButtom["fla_txtButtom"]);
         m_txtMyGold = new F_label(m_mcTop["fla_txtOwnGold"]);
         m_mcChuizi = Global.g_ResourcesManager.getResForDisObj("Yuandan2015_Chuizi_Mc") as MovieClip;
         m_mcLvChuizi = Global.g_ResourcesManager.getResForDisObj("Yuandan2015_ChuiziLv_Mc") as MovieClip;
         m_vecTabBtn = new Vector.<F_button>();
         m_txtCoinVec = new Vector.<F_label>();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            m_txtCoinVec.push(new F_label(m_mainView["fla_txt" + _loc2_]));
            m_txtCoinVec[_loc2_ - 1].bold = true;
            if(_loc2_ < 3)
            {
               _loc1_ = new F_button(m_mainView["fla_tabBtn" + _loc2_]);
               _loc1_.index = _loc2_;
               _loc1_.addEventListener("click",OnBtnTabClicked);
               m_vecTabBtn.push(_loc1_);
            }
            _loc2_++;
         }
         m_exchangeItemVec = new Vector.<Yuandan2015Item>();
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            m_exchangeItemVec.push(new Yuandan2015Item(m_mainView["fla_mc" + _loc3_],this,_loc3_));
            _loc3_++;
         }
         m_mcEggVec = new Vector.<CommonMouseZoom>();
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            if(_loc4_ == 3)
            {
               m_mcEggVec.push(new CommonMouseZoom(m_mainView["fla_mcEgg" + _loc4_],m_mcLvChuizi,false));
            }
            else
            {
               m_mcEggVec.push(new CommonMouseZoom(m_mainView["fla_mcEgg" + _loc4_],m_mcChuizi,false));
            }
            m_mcEggVec[_loc4_ - 1].content.addEventListener("click",onMouseCrack);
            (m_mcEggVec[_loc4_ - 1].content as MovieClip).gotoAndStop(1);
            m_mcEggVec[_loc4_ - 1].content.visible = false;
            _loc4_++;
         }
         m_txtNormalCur = new F_label(m_mainView["fla_txtNormalCur"]);
         m_btnCrackEgg = m_mainView["fla_btnCrack10"];
         m_btnCrackEgg.addEventListener("click",onMouseCrack10);
         m_btnBuyEgg = m_mainView["fla_btnBuy"];
         m_btnBuyEgg.addEventListener("click",onBuyClick);
         m_txtNormalCur.bold = true;
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         this.m_mainView.y = -100;
         this.m_mainView.x = -25;
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
      }
      
      private function updateGold(param1:LocalEvent = null) : void
      {
         m_txtMyGold.text = MoneyControl.getInstance().gold.toString();
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchTab(_loc2_.index);
      }
      
      public function switchTab(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecTabBtn)
         {
            _loc2_.selected = false;
         }
         m_tabIndex = param1;
         m_vecTabBtn[m_tabIndex - 1].selected = true;
         this.m_mcExchange.gotoAndStop(m_tabIndex);
         this.m_mcOwn.gotoAndStop(m_tabIndex);
         this.m_mcItemImg.gotoAndStop(m_tabIndex);
         this.m_txtTop.text = TOP_DESC[this.m_tabIndex];
         m_tip.tipContent = "规则说明：" + DESC_STR[this.m_tabIndex];
         showEgg();
         showExchange();
      }
      
      private function showEgg() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_mcEggVec.length)
         {
            m_mcEggVec[_loc2_].content.visible = false;
            _loc2_++;
         }
         if(this.m_tabIndex == 1)
         {
            m_mcEggVec[0].content.visible = true;
            m_curEgg = m_mcEggVec[0].content as MovieClip;
         }
         else
         {
            m_mcEggVec[2].content.visible = true;
            m_curEgg = m_mcEggVec[2].content as MovieClip;
         }
         if(this.m_tabIndex == 1)
         {
            m_txtNormalCur.text = m_funcData.getEggByType(2).toString();
         }
         else
         {
            m_txtNormalCur.text = m_funcData.getEggByType(4).toString();
         }
         _loc1_ = 0;
         while(_loc1_ < m_txtCoinVec.length)
         {
            m_txtCoinVec[_loc1_].text = m_funcData.getCoin(_loc1_ + 1 + (this.m_tabIndex - 1) * 3).toString();
            _loc1_++;
         }
         if(this.m_tabIndex == 1)
         {
            this.m_txtButtom.htmlText = "每砸够30个魂石彩蛋，必出1个七彩石，累积砸满90个彩蛋，保底出4个七彩石。你已经砸了<font color=\'#ff0000\'> " + m_funcData.breakYellowEgg + " </font>个魂石彩蛋";
         }
         else
         {
            this.m_txtButtom.htmlText = "每砸够30个惊喜彩蛋，必出1个金币，累积砸满80个彩蛋，保底出4个金币。你已经砸了<font color=\'#ff0000\'> " + m_funcData.breakColorEgg + " </font>个惊喜彩蛋";
         }
      }
      
      private function showExchange() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_exchangeItemVec.length)
         {
            m_exchangeItemVec[_loc1_].m_group = this.m_tabIndex;
            m_exchangeItemVec[_loc1_].readyToUpdate();
            _loc1_++;
         }
      }
      
      private function onMouseCharge(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onMouseMall(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataById(Yuandan2015Data.EGG_ITEM[this.m_tabIndex]);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("道具不存在");
            return;
         }
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,0,0,_loc2_,true);
      }
      
      protected function onMouseCrack10(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onRequest:* = function():void
         {
            m_curEgg.gotoAndStop(1);
            Yuandan2015Send.request_eggs_crack(10);
         };
         if(m_funcData.checkCanCrack(10))
         {
            m_curEgg.addFrameScript(m_curEgg.totalFrames - 1,onRequest);
            m_curEgg.gotoAndPlay(1);
            return;
         }
         PromptControl.getInstance().autoDestroyTextAtMousePosition("彩蛋数量不足");
      }
      
      private function onMouseCrack(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onRequest:* = function():void
         {
            m_curEgg.gotoAndStop(1);
            Yuandan2015Send.request_eggs_crack(1);
         };
         if(m_funcData.checkCanCrack())
         {
            m_curEgg.addFrameScript(m_curEgg.totalFrames - 1,onRequest);
            m_curEgg.gotoAndPlay(1);
            return;
         }
         PromptControl.getInstance().autoDestroyTextAtMousePosition("彩蛋数量不足");
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Yuandan2015";
         mainViewClass = "Yuandan2015_Mainview_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         switchTab(this.m_tabIndex);
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_txtMyGold.text = MoneyControl.getInstance().gold.toString();
         showEgg();
         showExchange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         switchTab(this.m_tabIndex);
         Yuandan2015Send.request_eggs_data();
      }
      
      public function receiveCrackRet(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         _loc4_ = 1;
         while(_loc4_ < param1.length)
         {
            if(param1[_loc4_] > 0)
            {
               _loc2_ = int(Yuandan2015Data.COIN_ITEM[_loc4_ - 1]);
               _loc3_ = int(param1[_loc4_]);
               _loc5_ = 0;
               while(_loc5_ < _loc3_)
               {
                  RewardBubbleControl.getInstance().addBubble(_loc2_,1,m_curEgg.localToGlobal(new Point(0,0)),1);
                  _loc5_++;
               }
            }
            _loc4_++;
         }
      }
   }
}

