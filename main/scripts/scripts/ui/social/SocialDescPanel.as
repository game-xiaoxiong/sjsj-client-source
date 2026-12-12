package ui.social
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.StyleSheet;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public final class SocialDescPanel extends CommonWindow
   {
      
      private var m_bg:MovieClip;
      
      private var m_vecTabBtn:Vector.<F_button>;
      
      private var m_vecMC:Vector.<MovieClip>;
      
      private var m_tabIndex:int = 0;
      
      private var m_mcPanel1:MovieClip;
      
      private var m_mcPanel2:MovieClip;
      
      private var m_mcTab2:MovieClip;
      
      private var m_mcTab1:MovieClip;
      
      public var channel:int;
      
      private var m_txtMasterDesc:F_label;
      
      private var m_txtIntimacyDesc:F_label;
      
      public function SocialDescPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initUI();
         showPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Friend_Res";
         mainViewClass = "SJ_SocialDesc_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      protected function initUI() : void
      {
         var _loc3_:int = 0;
         m_mainView.x = 90;
         m_mainView.y = 55;
         m_mcPanel1 = m_mainView["fla_mcPanel1"];
         m_mcPanel2 = m_mainView["fla_mcPanel2"];
         this.m_txtMasterDesc = new F_label(m_mcPanel2["fla_txtDesc"]);
         var _loc1_:String = "p{font-weight:700;font-size:14px;color:#0000FF;-webkit-text-stroke: 1px black;}";
         var _loc2_:StyleSheet = new StyleSheet();
         _loc2_.parseCSS(_loc1_);
         m_txtMasterDesc.textField.styleSheet = _loc2_;
         this.m_txtMasterDesc.htmlText = "<p>1、收徒条件：</p>可编辑收徒宣言，选择发布宣言\n条件：已收复城池；至少拥有<font color=\'#ff0000\'>6个2600以上战力</font>的武魂；当前没有未出师的徒弟；\n已出师的徒弟<font color=\'#FF0000\'>少于5个</font>；当前不是别人未出师的徒弟\n<p>2、拜师条件：</p>已收复城池；未拜过师；新角色创建<font color=\'#FF0000\'>12个月内</font>或拥有不超过<font color=\'#FF0000\'>4个2200以上战力</font>的武魂；当前没有未出师的徒弟\n<p>3、出师条件：</p>完成师徒任务获得学分，学分达到100以上师父即可领取出师奖励，\n徒弟可选择出师，同时每天任务将<font color=\'#FF0000\'>不再刷新</font>；徒弟选择<font color=\'#FF0000\'>【我要出师】</font>后才可领取出师奖励\n收徒（新角色创建12个月内）师父出师奖励：声望20000、神军石*10\n收徒（拥有不超过4个2200以上战力的武魂）师父出师奖励：声望15000、神军石*6\n<p>4、出师任务：</p>永久任务为整个任务期间都可完成的，每日任务有4个，每天将会刷新1次\n<p>5、解除关系：</p> 未出师的师徒关系可师父/徒弟<font color=\'#FF0000\'>单方面申请解除</font>\n（1）<font color=\'#FF0000\'>3天内</font>，另一方确认可马上解除关系，双方进入冷却期\n（2）<font color=\'#FF0000\'>3天后</font>，不管另一方是否确认，将<font color=\'#FF0000\'>自动解除关系</font>，发起方进入冷却期（首次\n自动解除关系没有冷却期）\n（3）<font color=\'#FF0000\'>连续2次</font>被拒绝解除关系申请，可申请强制解除关系，发起方进入惩罚冷却期\n7天\n不可解除关系：学分达到100后或出师后不可解除关系";
         m_vecTabBtn = new Vector.<F_button>();
         _loc3_ = 1;
         while(_loc3_ < 3)
         {
            m_vecTabBtn.push(new F_button(m_mainView["fla_mcPanel1"]["fla_btnTab" + _loc3_]));
            m_vecTabBtn[_loc3_ - 1].index = _loc3_;
            m_vecTabBtn[_loc3_ - 1].addEventListener("click",OnBtnTabClicked);
            _loc3_++;
         }
         m_mcTab1 = m_mcPanel1["fla_mcTab1"];
         m_mcTab2 = m_mcPanel1["fla_mcTab2"];
         m_mcTab2.visible = false;
         this.m_txtIntimacyDesc = new F_label(m_mcTab1["fla_txtDesc"]);
         this.m_txtIntimacyDesc.y -= 30;
         this.m_txtIntimacyDesc.htmlText = "1、聊天中点击玩家名字或在新主城点击添加好友，<font color=\'#ff0000\'>对方同意后</font>，可成为好友，进入好友列表中\n2、亲密度自成为好友后，开始计算，可通过<font color=\'#ff0000\'>赠送道具</font>或以下方式提升亲密度:\n   组队通关<font color=\'#ff0000\'>非远航副本</font>+4点(每天最高上限: 50)\n   组队通关<font color=\'#ff0000\'>远航副本</font>+2点 (每天最高上限: 50)\n   每天<font color=\'#ff0000\'>首次</font>私聊对方+1点\n   单个好友每天赠送亲密度道具上限为<font color=\'#ff0000\'>10个</font>\n3、删除好友后亲密度将会<font color=\'#ff0000\'>清零</font>，请谨慎删除\n4、双方亲密度达到<font color=\'#ff0000\'>100</font>以上可申请建立亲密关系，同一好友仅可建立一种亲密关系，\n   <font color=\'#ff0000\'>恋人关系</font>需要双方为<font color=\'#ff0000\'>异性</font>才能建立\n5、建立和解除关系需要<font color=\'#ff0000\'>双方同意</font>，成为亲密关系后可开始累计亲密关系等级，若对方\n   连续<font color=\'#ff0000\'>7天</font>未上线，申请解除关系将马上生效，关系解除后，亲密度等级印记将会消\n6、亲密关系解除后需在<font color=\'#ff0000\'>24小时</font>后才可再与同一个好友建立关系\n7、亲密关系等级\n   1级 100             2级 600\n   3级 1200            4级 2000\n   5级 3000            6级 4000\n   7级 5000            8级 6500\n   9级 8000            10级 10000";
         if(this.channel == 1)
         {
            switchTab(1);
         }
      }
      
      private function OnBtnTabClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         if(this.m_tabIndex != _loc2_.index)
         {
            switchTab(_loc2_.index);
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(this.m_mainView)
         {
            for each(var _loc2_:F_button in m_vecTabBtn)
            {
               _loc2_.selected = false;
            }
            if(this.m_tabIndex != param1)
            {
               this.m_tabIndex = param1;
            }
            this.m_mcTab1.visible = this.m_tabIndex == 1;
            this.m_mcTab2.visible = this.m_tabIndex == 2;
            m_vecTabBtn[this.m_tabIndex - 1].selected = true;
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = 466;
         measuredWidth = 255;
      }
      
      override public function show() : void
      {
         super.show();
         showPanel();
      }
      
      private function showPanel() : void
      {
         if(this.m_mainView)
         {
            this.m_mcPanel1.visible = this.channel == 1;
            this.m_mcPanel2.visible = this.channel == 2;
         }
         if(this.channel == 1)
         {
            switchTab(1);
         }
      }
      
      override public function hide() : void
      {
         super.hide();
      }
   }
}

