package newFunc.lvBuActivity
{
   import cfg.Global;
   import cookie.CacheData;
   import data.GameData;
   import data.propData.PropBaseData;
   import debuge.SoulSkillAnimationController;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.mallActivity.MallMainViewControl;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import utils.easing.TweenUtil;
   
   public class LvBuActivityPanel extends CommonWindow
   {
      
      private var m_grid:F_absGrid;
      
      private var m_btnOpen:SimpleButton;
      
      private var m_btnGo:F_button;
      
      private var m_btnReward:SimpleButton;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_mcList:Vector.<MovieClip>;
      
      private var m_curPanel:int;
      
      private var m_avatarAnimation:GuideSoulSkillAnimation;
      
      private var m_mcContainer:MovieClip;
      
      private var m_avatarDir:int;
      
      private var m_pointVec:Array;
      
      private var m_gridIndex:int;
      
      private var m_step:int;
      
      private var WALK_SPEED:int = 150;
      
      private var m_trunPage:Boolean = false;
      
      private var NewStoryArr:Array = [300451,300461,300471,300481];
      
      private var m_mcChance:MovieClip;
      
      private var m_propNum:int;
      
      private var m_isOpen:Boolean = false;
      
      private var m_isPlay:Boolean = false;
      
      private var m_txtTip:MovieClip;
      
      private var m_gridTip:F_absGrid;
      
      public function LvBuActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         m_btnOpen = m_mainView["fla_btnOpen"];
         m_btnOpen.addEventListener("click",onOpen);
         m_btnOpen.visible = false;
         m_btnGo = new F_button(m_mainView["fla_btnGo"]);
         m_btnGo.addEventListener("click",onGo);
         m_btnReward = m_mainView["fla_btnReward"];
         m_btnReward.addEventListener("click",onTask);
         m_btnPre = m_mainView["fla_btnPre"];
         m_btnPre.addEventListener("click",onPre);
         m_btnPre.visible = false;
         m_btnNext = m_mainView["fla_btnNext"];
         m_btnNext.addEventListener("click",onNext);
         m_curPanel = 0;
         m_txtTip = m_mainView["fla_txtTip"];
         m_gridTip = new F_absGrid(0,m_mainView["fla_gridTip"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(10183);
         _loc1_.quality = 4;
         m_gridTip.addOrUpdateIcon(_loc1_);
         m_mcContainer = m_mainView["fla_mcContainer"];
         m_mcContainer.visible = false;
         resetAvatarAnimation();
         initPoint();
      }
      
      private function initPoint() : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Object = null;
         var _loc16_:MovieClip = null;
         var _loc13_:MovieClip = null;
         _loc13_ = null;
         var _loc10_:Array = null;
         var _loc7_:PropBaseData = null;
         var _loc8_:F_absGrid = null;
         var _loc9_:MovieClip = null;
         var _loc11_:MovieClip = null;
         var _loc17_:TextField = null;
         var _loc2_:F_absGrid = null;
         var _loc14_:F_absGrid = null;
         var _loc15_:F_button = null;
         var _loc12_:F_button = null;
         var _loc4_:F_button = null;
         var _loc3_:F_button = null;
         m_mcList = new Vector.<MovieClip>();
         m_pointVec = [];
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            m_mcList.push(m_mainView["fla_mc" + _loc5_]);
            m_mcList[_loc5_].visible = false;
            m_pointVec[_loc5_] = [];
            if(_loc5_ < 4)
            {
               _loc6_ = 0;
               while(_loc6_ < 32)
               {
                  _loc1_ = LvBuActivityControl.getInstance().getDataByLayerAndPoint(_loc5_ + 1,_loc6_ + 1);
                  if(_loc1_)
                  {
                     m_pointVec[_loc5_].push(m_mainView["fla_mc" + _loc5_]["fla_mcPoint" + _loc6_]);
                     _loc16_ = m_pointVec[_loc5_][_loc6_];
                     if(_loc16_)
                     {
                        if(_loc1_["Event"] == 2)
                        {
                           _loc13_ = new MovieClip();
                           _loc13_ = addBox();
                           _loc13_.name = "Event" + _loc5_ + "_" + _loc6_;
                           _loc16_.addChild(_loc13_);
                        }
                        else if(_loc1_["Event"] == 1)
                        {
                           _loc13_ = new MovieClip();
                           _loc13_ = addChance();
                           _loc13_.name = "Event" + _loc5_ + "_" + _loc6_;
                           _loc16_.addChild(_loc13_);
                        }
                        else if(_loc1_["Event"] == 3)
                        {
                           _loc10_ = StringUtil.extractStringToArray(_loc1_["EvenRet"]);
                           _loc7_ = GameData.g_propList.getProp(_loc10_[0]);
                           _loc7_.curHeapNum = _loc10_[1];
                           if(_loc10_[0] == 10183)
                           {
                              _loc7_.quality = 4;
                           }
                           _loc8_ = new F_absGrid(0,m_mainView["fla_mc" + _loc5_]["fla_grid1"]);
                           _loc8_.addOrUpdateIcon(_loc7_);
                        }
                     }
                  }
                  _loc6_++;
               }
            }
            else
            {
               _loc9_ = m_mainView["fla_mc" + _loc5_]["fla_mc1"];
               _loc11_ = m_mainView["fla_mc" + _loc5_]["fla_mcProgress"];
               _loc9_.gotoAndStop(1);
               _loc11_.gotoAndStop(1);
               _loc17_ = m_mainView["fla_mc" + _loc5_]["fla_txtNum"];
               _loc2_ = new F_absGrid(0,m_mainView["fla_mc" + _loc5_]["fla_gridCost"]);
               _loc14_ = new F_absGrid(0,m_mainView["fla_mc" + _loc5_]["fla_gridReward"]);
               _loc14_.addOrUpdateIconByPropId(10154);
               _loc15_ = new F_button(m_mainView["fla_mc" + _loc5_]["fla_btnCost"]);
               _loc12_ = new F_button(m_mainView["fla_mc" + _loc5_]["fla_btnReward"]);
               _loc4_ = new F_button(m_mainView["fla_mc" + _loc5_]["fla_btnMall"]);
               _loc3_ = new F_button(m_mainView["fla_mc" + _loc5_]["fla_btnReset"]);
               _loc15_.addEventListener("click",onCost);
               _loc12_.addEventListener("click",onReward);
               _loc4_.addEventListener("click",onMall);
               _loc3_.addEventListener("click",onReset);
               m_pointVec[_loc5_].push(_loc9_,_loc11_,_loc17_,_loc2_,_loc14_,_loc15_,_loc12_,_loc4_,_loc3_);
            }
            _loc5_++;
         }
      }
      
      private function addBox() : MovieClip
      {
         return Global.g_ResourcesManager.getResForDisObj("LvBuActivityBox") as MovieClip;
      }
      
      private function addChance() : MovieClip
      {
         return Global.g_ResourcesManager.getResForDisObj("LvBuActivityChance") as MovieClip;
      }
      
      private function resetAvatarAnimation() : void
      {
         m_avatarAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(10183,11820201);
         m_avatarAnimation.setShadowScale(0.5);
         m_avatarAnimation.scaleX = 0.8;
         m_avatarAnimation.scaleY = 0.8;
         m_avatarAnimation.scaleZ = 0.8;
         m_avatarAnimation.resetPlayerData();
         m_mcContainer.addChild(m_avatarAnimation);
         m_mcContainer.visible = false;
         m_avatarAnimation.onStand(m_avatarDir);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "LvBuActivity";
         mainViewClass = "LvBuActivityPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         if(LvBuActivityControl.getInstance().m_walking)
         {
            return;
         }
         LvBuActivityControl.getInstance().m_walking = false;
         super.hide();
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
      
      private function onPre(param1:MouseEvent) : void
      {
         if(m_curPanel > 0)
         {
            m_curPanel = m_curPanel - 1;
            refrsh();
         }
      }
      
      private function onNext(param1:MouseEvent) : void
      {
         if(m_curPanel < 5)
         {
            m_curPanel = m_curPanel + 1;
            refrsh();
         }
      }
      
      private function onOpen(param1:MouseEvent) : void
      {
         m_btnOpen.visible = false;
         NewStoryModule.getInstance().startStory(300451);
         CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",300451);
         m_btnOpen.visible = false;
      }
      
      private function onTask(param1:MouseEvent) : void
      {
         LvBuActivityControl.getInstance().openTaskPanel();
      }
      
      private function onCost(param1:MouseEvent) : void
      {
         LvBuActivitySend.requestRescueGhostRandom();
      }
      
      private function onReset(param1:MouseEvent) : void
      {
         LvBuActivitySend.requestRescueGhostReset();
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         LvBuActivitySend.requestRescueGhostRandomReward();
      }
      
      private function onMall(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
         hide();
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         if(!m_propNum)
         {
            PromptControl.getInstance().autoDestroyText("次数不足");
            return;
         }
         if(!LvBuActivityControl.getInstance().m_walking)
         {
            if(m_curPanel != LvBuActivityControl.getInstance().step)
            {
               showCurPage();
            }
            LvBuActivitySend.requestRescueGhostGo();
            LvBuActivityControl.getInstance().m_walking = true;
         }
      }
      
      private function showCurPage() : void
      {
         var _loc1_:int = 0;
         m_curPanel = LvBuActivityControl.getInstance().step;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            if(_loc1_ == m_curPanel)
            {
               m_mcList[_loc1_].visible = true;
            }
            else
            {
               m_mcList[_loc1_].visible = false;
            }
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         if(!m_pointVec)
         {
            return;
         }
         m_step = LvBuActivityControl.getInstance().step;
         m_gridIndex = LvBuActivityControl.getInstance().point;
         m_curPanel = LvBuActivityControl.getInstance().step;
         if(m_step == 3 && m_gridIndex == 31)
         {
            m_curPanel = 4;
            m_isOpen = true;
         }
         else
         {
            m_isOpen = false;
         }
         refrsh();
      }
      
      private function refrsh() : void
      {
         m_btnOpen.visible = false;
         if(LvBuActivityControl.getInstance().checkShowNewStory(300451))
         {
            m_btnOpen.visible = true;
         }
         this.showAvatar();
         resetMc();
      }
      
      private function checkShow(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = CacheData.getInstance().getCacheNewStory("NEWSTORYARRAY");
         if(_loc3_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_] == param1)
               {
                  return false;
               }
               _loc2_++;
            }
         }
         return true;
      }
      
      private function showAvatar() : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:PropBaseData = null;
         _loc5_ = 0;
         m_propNum = LvBuActivityControl.getInstance().propNum;
         _loc6_ = GameData.g_propList.getProp(30188);
         _loc6_.curHeapNum = m_propNum;
         m_grid.addOrUpdateIcon(_loc6_);
         if(m_propNum)
         {
            m_grid.addGrey = false;
         }
         else
         {
            m_grid.addGrey = true;
         }
         var _loc4_:int = LvBuActivityControl.getInstance().step;
         var _loc7_:MovieClip = this.m_pointVec[_loc4_][LvBuActivityControl.getInstance().point];
         this.m_mcContainer.x = _loc7_.x - 100;
         this.m_mcContainer.y = _loc7_.y - 180;
         _loc3_ = LvBuActivityControl.getInstance().point;
         m_btnPre.visible = true;
         if(m_curPanel == 4 || m_curPanel == 0)
         {
            m_btnPre.visible = false;
         }
         m_btnNext.visible = true;
         if(m_curPanel == 4 || m_curPanel == _loc4_ && !m_isOpen)
         {
            m_btnNext.visible = false;
         }
         if(m_step != _loc4_)
         {
            m_curPanel = _loc4_;
            m_step = _loc4_;
            m_gridIndex = LvBuActivityControl.getInstance().point;
            if(checkShow(NewStoryArr[_loc4_]))
            {
               NewStoryModule.getInstance().startStory(NewStoryArr[_loc4_]);
               CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",NewStoryArr[_loc4_]);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            if(_loc3_ == m_curPanel)
            {
               if(m_curPanel == 0)
               {
                  if(LvBuActivityControl.getInstance().callBack)
                  {
                     m_mcList[_loc3_].visible = true;
                  }
               }
               else
               {
                  m_mcList[_loc3_].visible = true;
               }
               if(m_curPanel == 4)
               {
                  m_btnGo.visible = false;
                  m_btnReward.visible = false;
                  m_grid.visible = false;
                  m_txtTip.visible = false;
                  m_gridTip.visible = false;
                  _loc5_ = LvBuActivityControl.getInstance().progress;
                  _loc2_ = LvBuActivityControl.getInstance().rewardProp;
                  _loc1_ = (_loc5_ - 1) / 20 + 2;
                  if(_loc5_ == 0)
                  {
                     m_pointVec[_loc3_][0].gotoAndStop(1);
                  }
                  else if(_loc5_ < 100)
                  {
                     m_pointVec[_loc3_][0].gotoAndStop(_loc1_);
                  }
                  else
                  {
                     m_pointVec[_loc3_][0].gotoAndStop(7);
                  }
                  m_pointVec[_loc3_][1].gotoAndStop(_loc5_);
                  m_pointVec[_loc3_][2].text = _loc5_ + "%";
                  _loc6_ = GameData.g_propList.getProp(30189);
                  _loc6_.curHeapNum = _loc2_;
                  m_pointVec[_loc3_][3].addOrUpdateIcon(_loc6_);
                  m_pointVec[_loc3_][3].addGrey = false;
                  if(!_loc2_)
                  {
                     m_pointVec[_loc3_][3].addGrey = true;
                  }
                  m_pointVec[_loc3_][6].visible = true;
                  m_pointVec[_loc3_][5].visible = true;
                  m_pointVec[_loc3_][6].enabled = false;
                  if(_loc5_ == 100)
                  {
                     m_pointVec[_loc3_][6].enabled = true;
                     if(LvBuActivityControl.getInstance().isReward)
                     {
                        m_pointVec[_loc3_][6].visible = false;
                        m_pointVec[_loc3_][5].visible = false;
                        m_pointVec[_loc3_][3].addOrUpdateIconByPropId(30190);
                        _loc5_ = int(GameData.g_goodsList.getCountByItemId(30190));
                        if(_loc5_)
                        {
                           m_pointVec[_loc3_][3].addGrey = false;
                        }
                        else
                        {
                           m_pointVec[_loc3_][3].addGrey = true;
                        }
                     }
                  }
                  m_mcContainer.visible = false;
               }
               else
               {
                  m_btnGo.visible = true;
                  m_btnReward.visible = true;
                  m_grid.visible = true;
                  m_txtTip.visible = true;
                  m_gridTip.visible = true;
                  if(m_curPanel == _loc4_)
                  {
                     m_avatarAnimation.onStand();
                     m_mcContainer.visible = true;
                  }
                  else
                  {
                     m_mcContainer.visible = false;
                  }
               }
            }
            else
            {
               m_mcList[_loc3_].visible = false;
            }
            _loc3_++;
         }
      }
      
      private function resetMc() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         _loc3_ = 0;
         _loc1_ = null;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = 0;
            while(_loc3_ < 32)
            {
               if(m_pointVec[_loc2_][_loc3_])
               {
                  _loc1_ = m_pointVec[_loc2_][_loc3_].getChildByName("Event" + _loc2_ + "_" + _loc3_);
                  if(_loc1_)
                  {
                     _loc1_.visible = false;
                  }
               }
               _loc3_++;
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc2_ >= LvBuActivityControl.getInstance().step)
            {
               _loc3_ = 0;
               while(_loc3_ < 32)
               {
                  if(_loc3_ > LvBuActivityControl.getInstance().point)
                  {
                     if(m_pointVec[_loc2_][_loc3_])
                     {
                        _loc1_ = m_pointVec[_loc2_][_loc3_].getChildByName("Event" + _loc2_ + "_" + _loc3_);
                        if(_loc1_)
                        {
                           _loc1_.visible = true;
                        }
                     }
                  }
                  _loc3_++;
               }
            }
            _loc2_++;
         }
      }
      
      private function avatarWalk() : void
      {
         var _loc1_:int = 0;
         var _loc4_:Number = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_avatarDir = 1;
         this.m_gridIndex += 1;
         var _loc5_:MovieClip = this.m_pointVec[m_step][this.m_gridIndex];
         if(m_step == 3 && m_gridIndex == 31)
         {
            m_isPlay = true;
         }
         else
         {
            m_isPlay = false;
         }
         if(_loc5_)
         {
            _loc3_ = _loc5_.x - 100;
            _loc2_ = _loc5_.y - 180;
            _loc1_ = Point.distance(new Point(this.m_mcContainer.x,this.m_mcContainer.y),new Point(_loc3_,_loc2_));
            _loc4_ = _loc1_ / WALK_SPEED;
            if(_loc3_ < this.m_mcContainer.x)
            {
               m_avatarDir = -1;
            }
            m_avatarAnimation.onWalk(m_avatarDir);
            TweenUtil.tweenTo(this.m_mcContainer,_loc4_,{
               "x":_loc3_,
               "y":_loc2_,
               "onComplete":onAvatarWalkComplete
            });
         }
      }
      
      public function onStartWalk() : void
      {
         avatarWalk();
      }
      
      private function onAvatarWalkComplete(param1:*) : void
      {
         var _obj:* = param1;
         var onNext:* = function():void
         {
            showAvatar();
         };
         resetMc();
         m_avatarAnimation.onStand(m_avatarDir);
         if(m_step == 3 && m_gridIndex == 31)
         {
            m_curPanel = 4;
            m_isOpen = true;
         }
         else
         {
            m_isOpen = false;
         }
         if(m_isPlay)
         {
            if(checkShow(300491))
            {
               NewStoryModule.getInstance().startStory(300491,onNext);
               CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",300491);
               LvBuActivityControl.getInstance().m_walking = false;
            }
         }
         else
         {
            showAvatar();
         }
         LvBuActivityControl.getInstance().m_walking = false;
         LvBuActivityControl.getInstance().checkAdenture();
      }
   }
}

