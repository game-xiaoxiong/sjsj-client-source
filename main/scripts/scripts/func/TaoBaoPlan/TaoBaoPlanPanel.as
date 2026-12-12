package func.TaoBaoPlan
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.system.System;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class TaoBaoPlanPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var m_mcMeow:MovieClip;
      
      private var m_mcTree:MovieClip;
      
      private var m_btnStarTree:SimpleButton;
      
      private var m_btnShare:SimpleButton;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var m_rewardVec:Vector.<GridItem>;
      
      private var m_txtFertilizer:TextField;
      
      private var m_txtWater:TextField;
      
      private var m_btnFertilizer:SimpleButton;
      
      private var m_btnWater:SimpleButton;
      
      private var m_txtNeedScore:TextField;
      
      private var m_mcHarvest:MovieClip;
      
      private var m_txtHarvest:TextField;
      
      private var m_btnGetTaoZi:SimpleButton;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_gridSelect:F_absGrid;
      
      private var m_mcTreeBg:MovieClip;
      
      private var m_mcTip:MovieClip;
      
      private var m_mcLotteryTip:MovieClip;
      
      private var m_txtGrowVal:TextField;
      
      private var m_waterVec:Vector.<MovieClip>;
      
      private var m_flowerVec:Vector.<MovieClip>;
      
      private var m_mcAnimationTips:MovieClip;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_txtRefresh:TextField;
      
      private var m_cardVec:Vector.<CardItem>;
      
      private var m_mcShanZi:MovieClip;
      
      private var m_mcPic1:MovieClip;
      
      private var m_mcPic2:MovieClip;
      
      private var m_mcPic3:MovieClip;
      
      private var m_pic1Vec:Vector.<MovieClip>;
      
      private var m_pic2Vec:Vector.<MovieClip>;
      
      private var m_pic3Vec:Vector.<MovieClip>;
      
      private var m_btn1Vec:Vector.<SimpleButton>;
      
      private var m_btn2Vec:Vector.<SimpleButton>;
      
      private var m_btn3Vec:Vector.<SimpleButton>;
      
      private var m_mcFlowerCount:TextField;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnFinish:SimpleButton;
      
      private var m_mcGirdRwardEff:MovieClip;
      
      private var selectPic1:int = -1;
      
      private var selectPic2:int = -1;
      
      private var selectPic3:int = -1;
      
      private var WATER:int = 23003;
      
      private var FERTILIZER:int = 23004;
      
      private var FLOWER:int = 23005;
      
      private var _exchCount1:int = 0;
      
      private var _exchCount2:int = 0;
      
      private var _exchCount3:int = 0;
      
      public function TaoBaoPlanPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc5_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_tabBar.setButtonVisible(3,false);
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>说明：</font>\n<font color=\'#00FF00\'>1.</font>领取种子开始种树，全服种树人数越多，奖励越丰厚，可以分享活动给好友一起参与\n<font color=\'#00FF00\'>2.</font>每天会桃树旁会凝结水滴，单次最多出现4颗水滴，领取水滴后才会出现新的水滴，一天最多可领取110g水滴\n<font color=\'#00FF00\'>3.</font>施肥也可提升成长值，肥料可在【采集肥料】中派遣武魂完成任务获得，派遣武魂品质和战力高低影响采集时间\n<font color=\'#00FF00\'>4.</font>成长值达到200后桃树进入收获期开始结果，点击最上方的桃子可以自选大奖\n<font color=\'#00FF00\'>5.</font>收获期后每拥有50点成长值可收获桃子1个，随机获得桃树上任意一个桃子奖励\n<font color=\'#00FF00\'>6.</font>中途更换大奖不会影响当前次数，不同大奖保底数量不同\n<font color=\'#00FF00\'>概率公示：</font>\n大奖：0.1%\n高级洗魂珠：2%\n日月精华：  4%\n彩星魂碎片箱（大） 8%\nD型能量晶：11%\n活力果 21%\n彩星魂碎片包（小） 25%\n中级铜币卡 29%";
         m_mcMeow = m_mc1["fla_mcMeow"];
         m_btnStarTree = m_mcMeow["fla_btnStartTree"];
         m_btnStarTree.addEventListener("click",onStarTree);
         m_btnShare = m_mc1["fla_btnShare"];
         m_btnShare.addEventListener("click",onShare);
         m_mcProgress = m_mc1["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_mcProgress["fla_mcPercentage"];
         m_rewardVec = new Vector.<GridItem>();
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            m_rewardVec.push(new GridItem(m_mc1["fla_grid" + _loc3_],_loc3_ + 1));
            _loc3_++;
         }
         m_mcTree = m_mc1["fla_mcTree"];
         m_mcTree.visible = false;
         m_txtFertilizer = m_mcTree["fla_txtfertilizer"];
         m_txtWater = m_mcTree["fla_txtWater"];
         m_btnFertilizer = m_mcTree["fla_btnfertilizer"];
         m_btnFertilizer.addEventListener("click",onFertilizer);
         m_btnWater = m_mcTree["fla_btnWater"];
         m_btnWater.addEventListener("click",onWater);
         m_txtNeedScore = m_mcTree["fla_txtNeedScore"];
         m_txtNeedScore.visible = false;
         m_mcHarvest = m_mcTree["fla_mcHarvest"];
         m_mcHarvest.visible = false;
         m_txtHarvest = m_mcHarvest["fla_txtHarvest"];
         m_btnGetTaoZi = m_mcTree["fla_btnGetTaoZi"];
         m_btnGetTaoZi.addEventListener("click",onGetTaoZi);
         m_btnGetTaoZi.visible = false;
         m_btnSelect = m_mcTree["fla_btnSelect"];
         m_btnSelect.addEventListener("click",onSelect);
         m_btnSelect.addEventListener("mouseOver",onMouseOver2);
         m_btnSelect.addEventListener("mouseOut",onMouseOut2);
         m_btnSelect.visible = false;
         m_gridSelect = new F_absGrid(0,m_mcTree["fla_gridSelect"]);
         m_gridSelect.addEventListener("click",onSelect);
         m_gridSelect.visible = false;
         m_gridSelect.tipEnabled = false;
         m_mcLotteryTip = m_mcTree["fla_mcLotteryTip"];
         m_mcLotteryTip.visible = false;
         m_mcAnimationTips = m_mcTree["fla_mcAnimationTip"];
         m_mcAnimationTips.visible = false;
         m_mcTreeBg = m_mcTree["fla_mcTreeBg"];
         m_mcTreeBg.gotoAndStop(1);
         m_mcTreeBg.addEventListener("mouseOver",onMouseOver1);
         m_mcTreeBg.addEventListener("mouseOut",onMouseOut1);
         m_mcTip = m_mcTree["fla_mcMoveTip"];
         m_mcTip.visible = false;
         m_txtGrowVal = m_mcTip["fla_mcKuang"]["fla_txtGrowVal"];
         m_txtGrowVal.text = "0";
         m_flowerVec = new Vector.<MovieClip>();
         m_waterVec = new Vector.<MovieClip>();
         m_cardVec = new Vector.<CardItem>();
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            if(_loc4_ < 2)
            {
               m_flowerVec.push(m_mcTree["fla_mcFlower" + _loc4_]);
               m_flowerVec[_loc4_].addEventListener("mouseOver",onMouseOver);
               m_flowerVec[_loc4_].addEventListener("mouseOut",onMouseOut);
               m_flowerVec[_loc4_].visible = false;
               m_flowerVec[_loc4_].addEventListener("click",onClickFlower);
            }
            m_waterVec.push(m_mcTree["fla_mcWater" + _loc4_]);
            m_waterVec[_loc4_].addEventListener("mouseOver",onMouseOver);
            m_waterVec[_loc4_].addEventListener("mouseOut",onMouseOut);
            m_waterVec[_loc4_].visible = false;
            m_waterVec[_loc4_].addEventListener("click",onClickWater);
            _loc2_ = m_waterVec[_loc4_]["fla_mcWaterState"];
            _loc2_.gotoAndStop(1);
            m_cardVec.push(new CardItem(m_mc2["fla_mcTaskItem" + (_loc4_ + 1)],_loc4_ + 1));
            _loc4_++;
         }
         m_btnRefresh = m_mc2["fla_btnRefresh"];
         m_btnRefresh.addEventListener("click",onRefresh);
         m_txtRefresh = m_mc2["fla_txtRefresh"];
         m_mcShanZi = m_mc3["fla_mcShanZi"];
         m_mcFlowerCount = m_mc3["fla_txtFlowerCount"];
         m_gridReward = new F_absGrid(0,m_mc3["fla_gridReward"]);
         m_gridReward.addEventListener("click",onGetBigReward);
         m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
         var _loc1_:Object = m_data = TaoBaoPlanControl.getInstance().g_treeArr;
         var _loc6_:Array = CommonUtils.readRewardArrFromXML(_loc1_["ShanziReward"]);
         m_gridReward.addOrUpdateIcon(_loc6_[0]);
         m_mcHad = m_mc3["fla_mcHad"];
         m_mcHad.visible = false;
         m_mcGirdRwardEff = m_mc3["fla_mcGirdRwardEff"];
         m_mcGirdRwardEff.gotoAndStop(1);
         m_btnFinish = m_mc3["fla_btnFinish"];
         m_btnFinish.addEventListener("click",onFinish);
         m_mcPic1 = m_mcShanZi["fla_mcPic1"];
         m_mcPic1.gotoAndStop(1);
         m_mcPic2 = m_mcShanZi["fla_mcPic2"];
         m_mcPic2.gotoAndStop(1);
         m_mcPic2.visible = false;
         m_mcPic3 = m_mcShanZi["fla_mcPic3"];
         m_mcPic3.gotoAndStop(1);
         m_mcPic3.visible = false;
         m_pic1Vec = new Vector.<MovieClip>();
         m_pic2Vec = new Vector.<MovieClip>();
         m_pic3Vec = new Vector.<MovieClip>();
         m_btn1Vec = new Vector.<SimpleButton>();
         m_btn2Vec = new Vector.<SimpleButton>();
         m_btn3Vec = new Vector.<SimpleButton>();
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            m_pic1Vec.push(m_mc3["fla_mcPic1" + _loc5_]);
            m_pic2Vec.push(m_mc3["fla_mcPic2" + _loc5_]);
            m_pic3Vec.push(m_mc3["fla_mcPic3" + _loc5_]);
            m_pic1Vec[_loc5_].gotoAndStop(1);
            m_pic2Vec[_loc5_].gotoAndStop(1);
            m_pic3Vec[_loc5_].gotoAndStop(1);
            m_pic1Vec[_loc5_].addEventListener("click",onClick1);
            m_pic2Vec[_loc5_].addEventListener("click",onClick2);
            m_pic3Vec[_loc5_].addEventListener("click",onClick3);
            m_btn1Vec.push(m_mc3["fla_btnPic1" + _loc5_]);
            m_btn2Vec.push(m_mc3["fla_btnPic2" + _loc5_]);
            m_btn3Vec.push(m_mc3["fla_btnPic3" + _loc5_]);
            m_btn1Vec[_loc5_].addEventListener("click",onExch1);
            m_btn2Vec[_loc5_].addEventListener("click",onExch2);
            m_btn3Vec[_loc5_].addEventListener("click",onExch3);
            _loc5_++;
         }
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
      }
      
      private function updateGold(param1:LocalEvent) : void
      {
         this.update();
      }
      
      private function onFinish(param1:MouseEvent) : void
      {
         if(_exchCount1 <= 0 || _exchCount2 <= 0 || _exchCount3 <= 0)
         {
            PromptControl.getInstance().autoDestroyText("需要解锁三种装饰部件");
         }
         else
         {
            TaoBaoPlanControl.getInstance().openSavePanel();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         TaoBaoPlanControl.getInstance()._isClip = false;
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               this.updateTree();
               this.updateReward();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               this.updateTask();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               this.updateShanZi();
         }
      }
      
      public function updateTree() : void
      {
         var _loc1_:Array = TaoBaoPlanControl.getInstance().m_resourceList;
         m_mcTree.visible = TaoBaoPlanControl.getInstance()._isTree;
         m_mcTreeBg.gotoAndStop(TaoBaoPlanControl.getInstance().getGrowType());
         m_mcMeow.visible = !TaoBaoPlanControl.getInstance()._isTree;
         m_txtFertilizer.text = "0g";
         m_txtWater.text = "0g";
         if(_loc1_.length > 0)
         {
            if(_loc1_[FERTILIZER] != null)
            {
               m_txtFertilizer.text = _loc1_[FERTILIZER] + "g";
            }
            if(_loc1_[WATER] != null)
            {
               m_txtWater.text = _loc1_[WATER] + "g";
            }
         }
         m_txtGrowVal.text = TaoBaoPlanControl.getInstance().m_growVal + "/" + TaoBaoPlanControl.getInstance().getGrowTypeValue() + "(" + TaoBaoPlanControl.getInstance().getGrowTypeName() + ")";
         this.updateTime2();
         var _loc4_:Array = TaoBaoPlanControl.getInstance().m_flowerList;
         if(_loc4_.length > 0)
         {
            m_flowerVec[0].visible = _loc4_[0] == 1;
            m_flowerVec[1].visible = _loc4_[1] == 1;
         }
         m_mcHarvest.visible = TaoBaoPlanControl.getInstance().getGrowType() >= 5;
         m_btnGetTaoZi.visible = TaoBaoPlanControl.getInstance().getGrowType() >= 5;
         m_btnSelect.visible = TaoBaoPlanControl.getInstance().getGrowType() >= 5;
         m_txtHarvest.text = TaoBaoPlanControl.getInstance().m_taoziNum;
         m_gridSelect.visible = TaoBaoPlanControl.getInstance().getGrowType() >= 5 && TaoBaoPlanControl.getInstance().m_wish != 0;
         var _loc3_:Array = TaoBaoPlanControl.getInstance().m_selectList;
         if(TaoBaoPlanControl.getInstance()._alert && TaoBaoPlanControl.getInstance().getGrowType() >= 5)
         {
            m_mcAnimationTips.visible = _loc3_.length < 8 && TaoBaoPlanControl.getInstance().m_taoziNum > 0;
         }
         else
         {
            m_mcAnimationTips.visible = false;
         }
         var _loc2_:Array = TaoBaoPlanControl.getInstance().getLotteryBigReward(TaoBaoPlanControl.getInstance().m_wish - 1);
         var _loc5_:PropBaseData = GameData.g_propList.getProp(_loc2_[0]);
         if(_loc2_[0] == 620024 || _loc2_[0] == 620034)
         {
            _loc5_.quality = 6;
         }
         m_gridSelect.addOrUpdateIcon(_loc5_);
      }
      
      private function updateReward() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_rewardVec[_loc2_].update();
            _loc2_++;
         }
         var _loc1_:Object = TaoBaoPlanControl.getInstance().getRewardDataById(7);
         var _loc3_:int = int(_loc1_["Num"]);
         m_mcProgress.gotoAndStop(int(TaoBaoPlanControl.getInstance().m_joinedPeopleNum / _loc3_ * 100));
         m_mcPercentage.text = TaoBaoPlanControl.getInstance().m_joinedPeopleNum + "/" + _loc3_;
      }
      
      private function updateTask() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_cardVec[_loc1_].update();
            _loc1_++;
         }
         m_txtRefresh.text = TaoBaoPlanControl.getInstance().m_refreshCount;
      }
      
      public function updateTime1() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_cardVec[_loc1_].refreshTime();
            _loc1_++;
         }
      }
      
      public function updateTime2() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc6_:TextField = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:Array = TaoBaoPlanControl.getInstance().m_waterList;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = m_waterVec[_loc3_]["fla_mcWaterState"];
            _loc6_ = _loc2_["fla_txtTime"];
            m_waterVec[_loc3_].visible = false;
            _loc6_.text = "";
            if(_loc4_.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  if(_loc3_ + 1 == _loc4_[_loc5_][0])
                  {
                     m_waterVec[_loc3_].visible = true;
                     if(_loc4_[_loc5_][1] == 5)
                     {
                        _loc2_.gotoAndStop(1);
                     }
                     else
                     {
                        _loc2_.gotoAndStop(2);
                     }
                     _loc7_ = DateManage.getInstance().getTime().time / 1000;
                     _loc1_ = int(_loc4_[_loc5_][2]) - _loc7_;
                     if(_loc1_ > 0)
                     {
                        m_waterVec[_loc3_].filters = ColorTool.FILTER_GREY_COLOR;
                        _loc6_.text = this.getTimeEnd(_loc1_) + "后领取";
                     }
                     else
                     {
                        m_waterVec[_loc3_].filters = null;
                     }
                  }
                  _loc5_++;
               }
            }
            _loc3_++;
         }
      }
      
      private function updateShanZi() : void
      {
         var _loc2_:int = 0;
         _exchCount1 = 0;
         _exchCount2 = 0;
         _exchCount3 = 0;
         var _loc1_:Array = TaoBaoPlanControl.getInstance().m_resourceList;
         m_mcFlowerCount.text = "0";
         if(_loc1_.length > 0 && _loc1_[FLOWER] != null)
         {
            m_mcFlowerCount.text = _loc1_[FLOWER];
         }
         var _loc3_:Array = TaoBaoPlanControl.getInstance().m_exchList;
         if(_loc3_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_][0] == 1)
               {
                  _exchCount1 += 1;
                  m_btn1Vec[_loc3_[_loc2_][1] - 1].visible = false;
               }
               if(_loc3_[_loc2_][0] == 2)
               {
                  _exchCount2 += 1;
                  m_btn2Vec[_loc3_[_loc2_][1] - 1].visible = false;
               }
               if(_loc3_[_loc2_][0] == 3)
               {
                  _exchCount3 += 1;
                  m_btn3Vec[_loc3_[_loc2_][1] - 1].visible = false;
               }
               _loc2_++;
            }
         }
         m_mcHad.visible = TaoBaoPlanControl.getInstance().m_shanziRewardState == 1;
         if(TaoBaoPlanControl.getInstance().m_shanziRewardState == 0)
         {
            if(_exchCount1 > 0 && _exchCount2 > 0 && _exchCount3 > 0)
            {
               m_mcGirdRwardEff.gotoAndStop(2);
               m_gridReward.content.filters = null;
               m_mcRedPoint.visible = true;
            }
            else
            {
               m_mcGirdRwardEff.gotoAndStop(1);
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
               m_mcRedPoint.visible = false;
            }
         }
         else
         {
            m_mcGirdRwardEff.gotoAndStop(1);
            m_gridReward.content.filters = null;
            m_mcRedPoint.visible = false;
         }
      }
      
      private function resetData() : void
      {
         var _loc1_:int = 0;
         m_mcPic1.gotoAndStop(1);
         m_mcPic2.gotoAndStop(1);
         m_mcPic3.gotoAndStop(1);
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_pic1Vec[_loc1_].gotoAndStop(1);
            m_pic2Vec[_loc1_].gotoAndStop(1);
            m_pic3Vec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
      }
      
      private function onPreView() : void
      {
         this.resetData();
         if(selectPic1 >= 0)
         {
            m_pic1Vec[selectPic1].gotoAndStop(2);
            m_mcPic1.gotoAndStop(selectPic1 + 2);
            TaoBaoPlanControl.getInstance().selectPic1 = selectPic1;
         }
         if(selectPic2 >= 0)
         {
            m_pic2Vec[selectPic2].gotoAndStop(2);
            m_mcPic2.gotoAndStop(selectPic2 + 1);
            TaoBaoPlanControl.getInstance().selectPic2 = selectPic2;
         }
         if(selectPic3 >= 0)
         {
            m_pic3Vec[selectPic3].gotoAndStop(2);
            m_mcPic3.gotoAndStop(selectPic3 + 1);
            TaoBaoPlanControl.getInstance().selectPic3 = selectPic3;
         }
         m_mcPic2.visible = selectPic2 >= 0;
         m_mcPic3.visible = selectPic3 >= 0;
         TaoBaoPlanControl.getInstance().updateSavePanel();
      }
      
      private function onClick1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_pic1Vec.indexOf(MovieClip(param1.currentTarget));
         if(selectPic1 == _loc2_)
         {
            selectPic1 = -1;
            m_pic1Vec[_loc2_].gotoAndStop(1);
            m_mcPic1.gotoAndStop(1);
            TaoBaoPlanControl.getInstance().selectPic1 = selectPic1;
         }
         else
         {
            selectPic1 = _loc2_;
            this.onPreView();
         }
      }
      
      private function onClick2(param1:MouseEvent) : void
      {
         var _loc2_:int = m_pic2Vec.indexOf(MovieClip(param1.currentTarget));
         if(selectPic2 == _loc2_)
         {
            selectPic2 = -1;
            m_pic2Vec[_loc2_].gotoAndStop(1);
            m_mcPic2.visible = false;
            TaoBaoPlanControl.getInstance().selectPic2 = selectPic2;
         }
         else
         {
            selectPic2 = _loc2_;
            this.onPreView();
         }
      }
      
      private function onClick3(param1:MouseEvent) : void
      {
         var _loc2_:int = m_pic3Vec.indexOf(MovieClip(param1.currentTarget));
         if(selectPic3 == _loc2_)
         {
            selectPic3 = -1;
            m_pic3Vec[_loc2_].gotoAndStop(1);
            m_mcPic3.visible = false;
            TaoBaoPlanControl.getInstance().selectPic3 = selectPic3;
         }
         else
         {
            selectPic3 = _loc2_;
            this.onPreView();
         }
      }
      
      private function onClickFlower(param1:MouseEvent) : void
      {
         var _loc2_:int = m_flowerVec.indexOf(MovieClip(param1.currentTarget));
         TaoBaoPlanSend.requestPickWaterOrFlower(2,int(_loc2_ + 1));
      }
      
      private function onClickWater(param1:MouseEvent) : void
      {
         var _loc2_:int = m_waterVec.indexOf(MovieClip(param1.currentTarget));
         TaoBaoPlanSend.requestPickWaterOrFlower(1,int(_loc2_ + 1));
      }
      
      private function onGetBigReward(param1:MouseEvent) : void
      {
         TaoBaoPlanSend.requestShanZiReward();
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         TaoBaoPlanControl.getInstance()._isClip = true;
         TaoBaoPlanSend.requestRefreshTask();
      }
      
      private function onWater(param1:MouseEvent) : void
      {
         TaoBaoPlanSend.requestFeed(WATER);
      }
      
      private function onFertilizer(param1:MouseEvent) : void
      {
         TaoBaoPlanSend.requestFeed(FERTILIZER);
      }
      
      private function onGetTaoZi(param1:MouseEvent) : void
      {
         TaoBaoPlanSend.requestLottery();
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         TaoBaoPlanControl.getInstance().openSelectPanel();
      }
      
      private function onShare(param1:MouseEvent) : void
      {
         var _loc2_:String = "植桃迎春意，好礼正当季！种桃树，领取稀有魂解大礼，点击链接一起玩：http://sjsj.4399.com/";
         System.setClipboard(_loc2_);
         PromptControl.getInstance().autoDestroyText("复制成功，右键粘贴分享给好友！");
      }
      
      private function onStarTree(param1:MouseEvent) : void
      {
         TaoBaoPlanSend.requestPlant();
      }
      
      private function onExch1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btn1Vec.indexOf(SimpleButton(param1.currentTarget));
         TaoBaoPlanSend.requestExch(1,int(_loc2_ + 1));
      }
      
      private function onExch2(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btn2Vec.indexOf(SimpleButton(param1.currentTarget));
         TaoBaoPlanSend.requestExch(2,int(_loc2_ + 1));
      }
      
      private function onExch3(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btn3Vec.indexOf(SimpleButton(param1.currentTarget));
         TaoBaoPlanSend.requestExch(3,int(_loc2_ + 1));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TaoBaoPlanPanel";
         mainViewClass = "SJ_TaoBaoPlan_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.resetData();
         TaoBaoPlanControl.getInstance()._alert = false;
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
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
         _loc2_.stop();
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
         _loc2_.play();
      }
      
      private function onMouseOver1(param1:MouseEvent) : void
      {
         m_mcTip.visible = true;
      }
      
      private function onMouseOut1(param1:MouseEvent) : void
      {
         m_mcTip.visible = false;
      }
      
      private function onMouseOver2(param1:MouseEvent) : void
      {
         var _loc6_:PropBaseData = null;
         var _loc3_:TextField = null;
         var _loc4_:TextField = null;
         var _loc2_:TextField = null;
         var _loc5_:Array = TaoBaoPlanControl.getInstance().getLotteryBigReward(TaoBaoPlanControl.getInstance().m_wish - 1);
         if(_loc5_.length > 0)
         {
            m_mcLotteryTip.visible = TaoBaoPlanControl.getInstance().getGrowType() >= 5 && TaoBaoPlanControl.getInstance().m_wish != 0;
            _loc6_ = GameData.g_propList.getProp(_loc5_[0]);
            _loc3_ = m_mcLotteryTip["fla_txtName"];
            _loc3_.text = _loc6_.name;
            _loc4_ = m_mcLotteryTip["fla_txtLottery"];
            _loc4_.text = "保底次数:[" + _loc5_[_loc5_.length - 2] + "," + _loc5_[_loc5_.length - 1] + "]";
            _loc2_ = m_mcLotteryTip["fla_txtCount"];
            _loc2_.text = "当前次数:" + TaoBaoPlanControl.getInstance().m_baodiCount;
         }
      }
      
      private function onMouseOut2(param1:MouseEvent) : void
      {
         m_mcLotteryTip.visible = false;
      }
      
      private function getTimeEnd(param1:int) : String
      {
         var _loc4_:int = param1 % 60;
         var _loc3_:int = param1 / 60 % 60;
         var _loc2_:String = "";
         var _loc5_:String = "00";
         var _loc6_:String = "";
         if(_loc3_ > 0)
         {
            if(_loc3_.toString().length == 1)
            {
               _loc5_ = "0" + _loc3_.toString();
            }
            else
            {
               _loc5_ = _loc3_.toString();
            }
         }
         if(_loc4_ > 0)
         {
            if(_loc4_.toString().length == 1)
            {
               _loc2_ = "0" + _loc4_.toString();
            }
            else
            {
               _loc2_ = _loc4_.toString();
            }
         }
         else
         {
            _loc2_ = "00";
         }
         _loc6_ = _loc5_ + ":" + _loc2_;
         if(param1 <= 0)
         {
            _loc6_ = "0";
         }
         return _loc6_;
      }
   }
}

