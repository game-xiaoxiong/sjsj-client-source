package func.yunTai
{
   import control.load.ResetBitmap;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class YunTaiPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcTitle:MovieClip;
      
      private var m_txtDate:TextField;
      
      private var m_txtTotalCount:TextField;
      
      private var m_txtMaterial1:TextField;
      
      private var m_txtMaterial2:TextField;
      
      private var m_txtXuYuanCount:TextField;
      
      private var m_btnAdd1:SimpleButton;
      
      private var m_btnAdd2:SimpleButton;
      
      private var m_btnReq1:SimpleButton;
      
      private var m_btnReq5:SimpleButton;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_mcRedPoint5:MovieClip;
      
      private var m_mcTaskRedPoint:MovieClip;
      
      private var m_gridVec1:Vector.<YunTaiProGridItem>;
      
      private var m_gunziEffVec1:Vector.<MovieClip>;
      
      private var m_taskVec:Vector.<YTTaskItem>;
      
      private var m_gridVec2:Vector.<YunTaiRewardGirdItem>;
      
      private var m_gridVec3:Vector.<YunTaiRewardGirdItem>;
      
      private var m_selectGird:YunTaiRewardGirdItem;
      
      private var m_mcProgress:MovieClip;
      
      private var PROGRESS_FRAME:Array = [15,25,35,45,57,70,80,100];
      
      private var m_icon1:F_absGrid;
      
      private var m_icon2:F_absGrid;
      
      private const MATERIAL1:int = 30734;
      
      private const MATERIAL2:int = 30735;
      
      private var m_avatar:ResetBitmap;
      
      private var m_mcSoulHolder:MovieClip;
      
      public function YunTaiPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         super.abs_initChildrenName();
         m_mainView.x = 395;
         m_mainView.y = 121;
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动说明：</font>\n<font color=\'#00FF00\'>1.</font>消耗2个令牌或1个金牌可征召一次，令牌可通过完成任务获取，金牌可通过直接购买获取。\n<font color=\'#00FF00\'>2.</font>征召前必须选择征召目标，若当前没有目标，则无法进行征召。\n<font color=\'#00FF00\'>3.</font>确认征召目标后，会在下方显示征召目标保底次数 。\n<font color=\'#00FF00\'>4.</font>优+武魂在累计次数达<font color=\'#FFFF00\'>17次（含17次）</font>后有概率成功征召，且自<font color=\'#FFFF00\'>32次（含32次）</font>开始每次增加<font color=\'#00FF00\'>5%</font>的概率。\n<font color=\'#00FF00\'>5.</font>极武魂在累计次数达<font color=\'#FFFF00\'>35次（含35次）</font>后有概率成功征召，且自<font color=\'#FFFF00\'>62次（含62次）</font>开始每次增加<font color=\'#00FF00\'>5%</font>的概率。\n<font color=\'#00FF00\'>6.</font>突破道具在累计次数达<font color=\'#FFFF00\'>25次（含25次）</font>后有概率成功征召，且自<font color=\'#FFFF00\'>47次（含47次）</font>开始每次增加<font color=\'#00FF00\'>5%</font>的概率。\n<font color=\'#00FF00\'>7.</font>累计次数指当前目标的征召次数，成功征召后累计次数会清零，若更改征召目标，则保底次数和概率重新计算。\n<font color=\'#00FF00\'>概率说明：</font>\n" + YunTaiControl.getInstance().getRatioDesc();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnTab1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnTab2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcTab1"];
         m_mc2 = m_mainView["fla_mcTab2"];
         m_mc2.visible = false;
         m_mcTitle = m_mainView["fla_mcTitle"];
         m_mcTitle.gotoAndStop(1);
         m_txtDate = m_mainView["fla_txtDate"];
         m_txtDate.text = "";
         m_txtTotalCount = m_mainView["fla_txtTotalCount"];
         m_txtTotalCount.text = "0";
         m_txtMaterial1 = m_mainView["fla_txtMaterial1"];
         m_txtMaterial1.text = "0";
         m_txtMaterial2 = m_mainView["fla_txtMaterial2"];
         m_txtMaterial2.text = "0";
         m_txtXuYuanCount = m_mainView["fla_txtXuYuanCount"];
         m_txtXuYuanCount.text = "暂未征召";
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_btnAdd1 = m_mainView["fla_btnAdd1"];
         m_btnAdd1.addEventListener("click",onAdd1);
         m_btnAdd1.visible = false;
         m_btnAdd2 = m_mainView["fla_btnAdd2"];
         m_btnAdd2.addEventListener("click",onAdd2);
         m_btnReq1 = m_mainView["fla_btnRequest1"];
         m_btnReq1.addEventListener("click",onRequest1);
         m_btnReq5 = m_mainView["fla_btnRequest5"];
         m_btnReq5.addEventListener("click",onRequest5);
         m_mcRedPoint1 = m_mainView["fla_mTaskcRedPoint1"];
         m_mcRedPoint5 = m_mainView["fla_mTaskcRedPoint5"];
         m_mcTaskRedPoint = m_mainView["fla_mTaskcRedPoint"];
         m_mcRedPoint1.visible = false;
         m_mcRedPoint5.visible = false;
         m_mcTaskRedPoint.visible = false;
         m_gridVec1 = new Vector.<YunTaiProGridItem>();
         m_gunziEffVec1 = new Vector.<MovieClip>();
         m_taskVec = new Vector.<YTTaskItem>();
         m_gridVec2 = new Vector.<YunTaiRewardGirdItem>();
         _loc6_ = 0;
         while(_loc6_ < 8)
         {
            m_gridVec1.push(new YunTaiProGridItem(m_mainView["fla_mcGrid" + (_loc6_ + 1)],_loc6_ + 1));
            m_gunziEffVec1.push(m_mainView["fla_mcEff" + (_loc6_ + 1)]);
            m_gunziEffVec1[_loc6_].gotoAndStop(1);
            if(_loc6_ < 5)
            {
               if(_loc6_ < 3)
               {
                  m_taskVec.push(new YTTaskItem(m_mc2["fla_mcTaskItem" + (_loc6_ + 1)] as MovieClip,_loc6_ + 1));
               }
               m_gridVec2.push(new YunTaiRewardGirdItem(m_mainView["fla_mcReward" + (_loc6_ + 1)] as MovieClip,_loc6_ + 1,1));
               m_gridVec2[_loc6_].setFrameState(1);
            }
            _loc6_++;
         }
         m_gridVec3 = new Vector.<YunTaiRewardGirdItem>();
         _loc7_ = 0;
         while(_loc7_ < 12)
         {
            m_gridVec3.push(new YunTaiRewardGirdItem(m_mc1["fla_mcGirdReward" + (_loc7_ + 1)] as MovieClip,_loc7_ + 1,3));
            _loc7_++;
         }
         m_selectGird = new YunTaiRewardGirdItem(m_mainView["fla_mcSelected"] as MovieClip,0,2);
         m_selectGird.setFrameState(2);
         m_icon1 = new F_absGrid(0,m_mainView["fla_mcIcon1"]);
         m_icon2 = new F_absGrid(0,m_mainView["fla_mcIcon2"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30734);
         m_icon1.addOrUpdateIcon(_loc2_);
         var _loc8_:PropBaseData = GameData.g_propList.getProp(30735);
         m_icon2.addOrUpdateIcon(_loc8_);
         m_avatar = new ResetBitmap();
         m_mcSoulHolder = m_mainView["fla_mcAvatarHolder"] as MovieClip;
         m_mcSoulHolder.addChild(m_avatar);
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("PLATFORM_COMMANDER");
         var _loc9_:String = _loc1_["Param4"];
         var _loc5_:Array = _loc9_.split(";");
         _loc3_ = [];
         _loc4_ = [];
         _loc3_ = _loc5_[0].split(",");
         _loc4_ = _loc5_[1].split(",");
         m_txtDate.text = _loc3_[0] + "." + _loc3_[1] + "~" + _loc4_[0] + "." + _loc4_[1];
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         var _loc7_:int = 0;
         var _loc1_:Object = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc12_:Array = null;
         var _loc6_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_mcTitle.gotoAndStop(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
         }
         m_mcProgress.gotoAndStop(1);
         _loc7_ = 0;
         while(_loc7_ < 8)
         {
            if(_loc7_ < 3)
            {
               m_taskVec[_loc7_].update();
            }
            m_gridVec1[_loc7_].update();
            m_gunziEffVec1[_loc7_].gotoAndStop(1);
            _loc1_ = YunTaiControl.getInstance().getProReward(_loc7_ + 1);
            _loc9_ = YunTaiControl.getInstance().m_proRewardList;
            if(YunTaiControl.getInstance().m_curProCount >= int(_loc1_["Cond"]))
            {
               m_gunziEffVec1[_loc7_].gotoAndStop(2);
               m_mcProgress.gotoAndStop(PROGRESS_FRAME[_loc7_]);
            }
            if(_loc9_ != null)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc9_.length)
               {
                  _loc3_ = _loc9_[_loc10_] - 1;
                  m_gunziEffVec1[_loc3_].gotoAndStop(1);
                  _loc10_++;
               }
            }
            _loc7_++;
         }
         _loc8_ = 0;
         while(_loc8_ < 12)
         {
            m_gridVec3[_loc8_].setFrameState(1);
            m_gridVec3[_loc8_].update();
            _loc8_++;
         }
         m_selectGird.update();
         var _loc11_:int = YunTaiControl.getInstance().m_selectId;
         if(_loc11_ == 0)
         {
            m_avatar.getBitmapDataByStr("");
            m_txtXuYuanCount.text = "暂未征召";
         }
         else
         {
            m_txtXuYuanCount.text = YunTaiControl.getInstance().m_totalLotteryCount + "/" + YunTaiControl.getInstance().getAllRewardRatio(_loc11_);
         }
         var _loc2_:Object = YunTaiControl.getInstance().getAllReward(_loc11_);
         if(_loc2_ != null)
         {
            m_avatar.getBitmapDataByStr(_loc2_["SoulRes"]);
            _loc12_ = _loc2_["Pos"].split(",");
            m_avatar.x = _loc12_[0];
            m_avatar.y = _loc12_[1];
         }
         m_txtTotalCount.text = YunTaiControl.getInstance().m_totalProCount;
         var _loc4_:Array = YunTaiControl.getInstance().m_materialList;
         this.m_mcRedPoint1.visible = false;
         this.m_mcRedPoint5.visible = false;
         var _loc5_:int = YunTaiControl.getInstance()._firstOpen1;
         if(_loc4_ != null)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               if(_loc4_[_loc6_][0] == 30734)
               {
                  this.m_txtMaterial1.text = _loc4_[_loc6_][1];
                  this.m_mcRedPoint1.visible = _loc4_[_loc6_][1] >= 2 && _loc5_;
                  this.m_mcRedPoint5.visible = _loc4_[_loc6_][1] >= 10 && _loc5_;
               }
               if(_loc4_[_loc6_][0] == 30735)
               {
                  this.m_txtMaterial2.text = _loc4_[_loc6_][1];
                  this.m_mcRedPoint1.visible = _loc4_[_loc6_][1] >= 1 && _loc5_;
                  this.m_mcRedPoint5.visible = _loc4_[_loc6_][1] >= 5 && _loc5_;
               }
               _loc6_++;
            }
         }
      }
      
      public function setTaskRedPoint(param1:Boolean) : void
      {
         if(m_mcTaskRedPoint != null)
         {
            this.m_mcTaskRedPoint.visible = param1;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YunTaiDianJiang";
         mainViewClass = "SJ_YunTai_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         YunTaiControl.getInstance()._firstOpen1 = 0;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onAdd1(param1:MouseEvent) : void
      {
      }
      
      private function onAdd2(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(2778);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc2_.prop.itemId);
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      private function onRequest1(param1:MouseEvent) : void
      {
         YunTaiControl.getInstance().lotteryType = 1;
         YunTaiSend.requestLottery(1);
      }
      
      private function onRequest5(param1:MouseEvent) : void
      {
         YunTaiControl.getInstance().lotteryType = 5;
         YunTaiSend.requestLottery(5);
      }
   }
}

