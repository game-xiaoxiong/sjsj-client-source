package newFunc.guojiaActivity
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.dongzhuoExchange.protocal.DongzhuoCallback;
   import func.signIn.nationday.NationDay20140928Control;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import ui.newGuide.panel.Monster4StoryAnimation;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_BitmapButton;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   import utils.easing.TweenUtil;
   
   public class GuojiaActivityPanel extends CommonWindow
   {
      
      private var m_mcContainer:MovieClip;
      
      private var m_avatarAnimation:GuideSoulSkillAnimation;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mc4:MovieClip;
      
      private var m_mc4Container2:MovieClip;
      
      private var m_btnBuy:SimpleButton;
      
      private var curPage1:MovieClip;
      
      private var curPage2:MovieClip;
      
      private var m_pointList:Vector.<MovieClip>;
      
      private var m_randomIndex:int;
      
      private var m_passList:Array;
      
      private var m_soulList:Array;
      
      private var m_containerList:Vector.<MovieClip>;
      
      private var m_btnGoList:Vector.<F_button>;
      
      private var m_monsterArr:Array;
      
      private var m_btnClose:SimpleButton;
      
      private var m_mcFlower:MovieClip;
      
      public function GuojiaActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc7_:* = null;
         var _loc9_:Monster4StoryAnimation = null;
         var _loc13_:F_label = null;
         var _loc11_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc12_:int = 0;
         var _loc10_:F_button = null;
         var _loc8_:AdventureData = null;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         super.abs_initChildrenName();
         var _loc6_:Object = TopButtonControl.getInstance().getActitiyDataByActId(33);
         m_passList = StringUtil.extractStringToNumberArray(_loc6_["Param1"]);
         m_soulList = StringUtil.extractStringToNumberArray(_loc6_["Param2"]);
         m_pointList = new Vector.<MovieClip>();
         m_btnGoList = new Vector.<F_button>();
         m_containerList = new Vector.<MovieClip>();
         m_monsterArr = [];
         m_mc1 = m_mainView["fla_mc1"];
         m_mc2 = m_mainView["fla_mc2"];
         m_mc3 = m_mainView["fla_mc3"];
         m_mc4 = m_mainView["fla_mc4"];
         m_btnBuy = m_mainView["fla_mc3"]["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuy);
         m_btnClose = m_mainView["fla_btnClose"];
         m_btnClose.addEventListener("click",onClose);
         var _loc1_:Array = [];
         if(m_mainView["fla_mc3"]["fla_mcName2"])
         {
            _txtWo = new F_label(m_mainView["fla_mc3"]["fla_mcName2"]["fla_txtName"]);
            _txtWo.text = "置换之涡";
         }
         _loc3_ = 1;
         while(_loc3_ < 5)
         {
            _loc12_ = 1;
            while(_loc12_ < 4)
            {
               if(m_mainView["fla_mc" + _loc3_]["fla_btn" + _loc12_])
               {
                  _loc10_ = new F_button(m_mainView["fla_mc" + _loc3_]["fla_btn" + _loc12_]);
                  _loc10_.addEventListener("click",onGo);
                  m_btnGoList.push(_loc10_);
               }
               _loc12_++;
            }
            if(m_mainView["fla_mc" + _loc3_]["fla_mcName"])
            {
               _loc13_ = new F_label(m_mainView["fla_mc" + _loc3_]["fla_mcName"]["fla_txtName"]);
               _loc1_.push(_loc13_);
            }
            if(m_mainView["fla_mc" + _loc3_]["fla_mcName1"])
            {
               _loc13_ = new F_label(m_mainView["fla_mc" + _loc3_]["fla_mcName1"]["fla_txtName"]);
               _loc1_.push(_loc13_);
            }
            if(m_mainView["fla_mc" + _loc3_]["fla_mcContainer"])
            {
               _loc11_ = m_mainView["fla_mc" + _loc3_]["fla_mcContainer"];
               if(_loc3_ == 3)
               {
                  _loc11_.scaleX = -1;
               }
               m_containerList.push(_loc11_);
            }
            if(m_mainView["fla_mc" + _loc3_]["fla_mcContainer1"])
            {
               _loc11_ = m_mainView["fla_mc" + _loc3_]["fla_mcContainer1"];
               _loc11_.scaleX = -1;
               m_containerList.push(_loc11_);
            }
            _loc3_++;
         }
         m_btnGoList[2].visible = false;
         _loc3_ = 0;
         while(_loc3_ < m_passList.length)
         {
            if(_loc1_[_loc3_])
            {
               _loc1_[_loc3_].bold = true;
               if(m_passList[_loc3_] == -1)
               {
                  _loc1_[_loc3_].text = "幻相残影";
               }
               else if(m_passList[_loc3_] == 200331)
               {
                  _loc1_[_loc3_].text = "调虎离山";
               }
               else if(m_passList[_loc3_] == 200341)
               {
                  _loc1_[_loc3_].text = "剑与问道";
               }
               else if(m_passList[_loc3_] == 200351)
               {
                  _loc1_[_loc3_].text = "高洁灵魂";
               }
               else
               {
                  _loc8_ = AdventureModel.getInstance().getDataById(m_passList[_loc3_]);
                  _loc1_[_loc3_].text = _loc8_.passName;
               }
            }
            if(m_containerList[_loc3_])
            {
               _loc9_ = new Monster4StoryAnimation();
               if(_loc3_ == 4)
               {
                  _loc9_.resetMonster(m_soulList[_loc3_],-1);
               }
               else
               {
                  _loc9_.resetMonster(m_soulList[_loc3_],1);
               }
               m_containerList[_loc3_].addChild(_loc9_);
               m_monsterArr.push(_loc9_);
               m_containerList[_loc3_].buttonMode = true;
               m_containerList[_loc3_].addEventListener("click",onClick);
            }
            _loc3_++;
         }
         _loc9_ = new Monster4StoryAnimation();
         _loc9_.resetMonster(m_soulList[7],1,12);
         m_monsterArr.push(_loc9_);
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc5_ = m_mainView["fla_mc3"]["fla_mcPoint" + _loc4_];
            if(_loc5_)
            {
               m_pointList.push(_loc5_);
            }
            m_pointList[_loc4_].visible = false;
            _loc4_++;
         }
         m_randomIndex = Math.random() * m_pointList.length;
         var _loc2_:F_BitmapButton = new F_BitmapButton();
         m_pointList[m_randomIndex].addChild(_loc2_);
         _loc2_.getBitmapData("BaoXiang");
         _loc2_.clickCallback = onClick1;
         _loc2_.visible = false;
         m_mcFlower = m_mainView["fla_mcFlowerFall"];
         m_mcFlower.visible = false;
      }
      
      public function AnimationStart() : void
      {
         m_mcFlower.addEventListener("enterFrame",onEnterFrame);
         m_mcFlower.visible = true;
         m_mcFlower.gotoAndPlay(1);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            m_mcFlower.visible = false;
            m_mcFlower.gotoAndPlay(1);
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         AdventureMapContorl.showBg = true;
      }
      
      private function onClick1() : void
      {
      }
      
      public function hideBox() : void
      {
         m_pointList[m_randomIndex].visible = false;
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         GuojiaActivityControl.getInstance().openExchPanel();
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnGoList.indexOf(F_button(param1.currentTarget));
         m_mc3.visible = false;
         m_mc4.visible = false;
         switch(_loc2_)
         {
            case 0:
               curPage1 = m_mc1;
               curPage2 = m_mc2;
               break;
            case 1:
               curPage1 = m_mc2;
               curPage2 = m_mc1;
               break;
            case 3:
               curPage1 = m_mc2;
               curPage2 = m_mc3;
               break;
            case 4:
               curPage1 = m_mc3;
               curPage2 = m_mc2;
               break;
            case 5:
               curPage1 = m_mc4;
               curPage2 = m_mc2;
         }
         curPage2.visible = true;
         curPage2.alpha = 0.5;
         TweenUtil.tweenTo(curPage1,0.5,{
            "alpha":0,
            "onComplete":recycleThis
         });
         TweenUtil.tweenTo(curPage2,0.5,{"alpha":1});
      }
      
      private function recycleThis(param1:*) : void
      {
         curPage1.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         _index = m_containerList.indexOf(MovieClip(param1.currentTarget));
         trace(_index);
         if(m_passList[_index] == -1)
         {
            NationDay20140928Control.getInstance().openPanel();
         }
         else
         {
            AdventureMapContorl.showBg = false;
            AdventureMapContorl.getInstance().openToPass(m_passList[_index]);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GuojiaActivity";
         mainViewClass = "GuojiaActivityPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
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
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         if(!DongzhuoCallback.gotReward)
         {
            m_pointList[m_randomIndex].visible = true;
         }
         else
         {
            m_pointList[m_randomIndex].visible = false;
         }
         m_monsterArr[0].resetMonster(m_soulList[0],1);
         _loc1_ = 0;
         while(_loc1_ < m_monsterArr.length)
         {
            if(_loc1_ == 4)
            {
               m_monsterArr[_loc1_].resetMonster(m_soulList[_loc1_],-1);
            }
            else
            {
               m_monsterArr[_loc1_].resetMonster(m_soulList[_loc1_],1);
            }
            _loc1_++;
         }
      }
   }
}

