package newFunc.starNightDance
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   
   public class HitOffPanel extends CommonWindow
   {
      
      private var m_btnGo1:SimpleButton;
      
      private var m_btnGo2:SimpleButton;
      
      private var m_txtMaterialNum:TextField;
      
      private var m_txtLeftNum:TextField;
      
      private var m_gunziVec:Vector.<HitOffAvatar>;
      
      private var m_LineList:Vector.<MovieClip>;
      
      private var m_mchelp:F_itemTip;
      
      private var m_help:F_itemTip;
      
      public function HitOffPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtMaterialNum = m_mainView["fla_txtNum"];
         m_txtLeftNum = m_mainView["fla_txtLeftNum"];
         m_btnGo1 = m_mainView["fla_btnGo1"] as SimpleButton;
         m_btnGo2 = m_mainView["fla_btnGo2"] as SimpleButton;
         m_btnGo1.addEventListener("click",onGo1);
         m_btnGo2.addEventListener("click",onGo2);
         m_gunziVec = new Vector.<HitOffAvatar>();
         m_LineList = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            if(_loc1_ < 4)
            {
               this.m_gunziVec.push(new HitOffAvatar(m_mainView["fla_mcSoul" + _loc1_],_loc1_ + 1));
            }
            m_LineList.push(m_mainView["fla_mcLine" + (_loc1_ + 1)]);
            m_LineList[_loc1_].visible = false;
            _loc1_++;
         }
         m_mchelp = new F_itemTip(m_mainView["fla_mcHelp"]);
         m_mchelp.tipWidth = 300;
         m_mchelp.tipContent = "<font color=\'#FFFF00\'>传讯飞星：</font>可用于武魂结缘，每次头像两两相连需要消耗传讯飞星*5\n<font color=\'#FFFF00\'>获取方式：</font>活动副本虚空梦寐和致终末地、商城购买";
         m_help = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_help.tipWidth = 360;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "StarNightDance";
         mainViewClass = "SJ_HitOff_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.clean();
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
      
      private function onGo1(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(181062);
         this.hide();
         StarNightDanceControl.getInstance().closePanel();
      }
      
      private function onGo2(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(181072);
         this.hide();
         StarNightDanceControl.getInstance().closePanel();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         clean();
         var _loc6_:Array = StarNightDanceControl.getInstance().avatarArr;
         if(_loc6_)
         {
            _loc3_ = 0;
            while(_loc3_ < 4)
            {
               this.m_gunziVec[_loc3_].resetData(_loc6_[_loc3_]);
               _loc3_++;
            }
         }
         var _loc1_:Array = StarNightDanceControl.getInstance().lineArr;
         if(_loc1_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc5_ = StarNightDanceControl.getInstance().twoSelectPoint(_loc1_[_loc4_][0],_loc1_[_loc4_][1]) - 1;
               if(_loc5_ >= 0 && _loc5_ < 6)
               {
                  if(StarNightDanceControl.getInstance().isGuanFangQY(_loc1_[_loc4_][0],_loc1_[_loc4_][1]))
                  {
                     m_LineList[_loc5_].gotoAndStop(2);
                  }
                  else
                  {
                     m_LineList[_loc5_].gotoAndStop(1);
                  }
                  m_LineList[_loc5_].visible = true;
               }
               _loc4_++;
            }
         }
         if(StarNightDanceControl.getInstance().starNums >= 5)
         {
            m_txtMaterialNum.htmlText = "<font color=\'#00FF33\'>" + StarNightDanceControl.getInstance().starNums + "</font>/5";
         }
         else
         {
            m_txtMaterialNum.htmlText = "<font color=\'#FF0000\'>" + StarNightDanceControl.getInstance().starNums + "</font>/5";
         }
         var _loc2_:int = StarNightDanceControl.getInstance().m_matchTimes;
         m_help.tipContent = "活动中结缘的武魂出现以下情况可获得不同奖励:\n 1.良缘夙缔，佳偶天成: 奖励织情缘结*30,\n 2.飞星一线，相识即缘: 奖励织情缘结*10,\n 3.一别两宽，各自安好: 奖励织情缘结*10,\n 4.笃情相思，缘分未至: 奖励织情缘结*10,\n\n 注:目前你已经完成了<font color=\'#00FF00\'>" + _loc2_ + "</font>轮连线,每次连线需要消耗传讯飞星*5";
         if(_loc2_ == 0)
         {
            m_txtLeftNum.htmlText = "本轮存在官方情缘";
         }
         else
         {
            _loc7_ = StarNightDanceControl.getInstance().nextKeyTimes() - (_loc2_ + 1);
            if(_loc7_ < 0)
            {
               if(int((_loc2_ + 1) % 2 + 1) == 2)
               {
                  m_txtLeftNum.htmlText = "本轮存在官方情缘";
               }
               else
               {
                  m_txtLeftNum.htmlText = "还剩<font color=\'#FFFF00\'>" + (int((_loc2_ + 1) % 2 + 1)) + "</font>轮一定找到官方情缘";
               }
            }
            else if(_loc7_ == 0)
            {
               m_txtLeftNum.htmlText = "本轮存在官方情缘";
            }
            else
            {
               m_txtLeftNum.htmlText = "还剩<font color=\'#FFFF00\'>" + _loc7_ + "</font>轮一定找到官方情缘";
            }
         }
      }
      
      public function clean() : void
      {
         var _loc1_:int = 0;
         StarNightDanceControl.getInstance().selectId = 0;
         StarNightDanceControl.getInstance().firstSelect = 0;
         StarNightDanceControl.getInstance().secondSelect = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            if(_loc1_ < 4)
            {
               m_gunziVec[_loc1_].clean();
            }
            m_LineList[_loc1_].visible = false;
            _loc1_++;
         }
      }
   }
}

