package func.horoscope
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class HoroscopePanel extends CommonWindow
   {
      
      private var m_mc1:Horoscopepanel1;
      
      private var m_mc2:Horoscopepanel2;
      
      private var m_mc3:Horoscopepanel3;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_tip:F_itemTip;
      
      public function HoroscopePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mc1 = new Horoscopepanel1(m_mainView["fla_mc1"] as MovieClip);
         m_mc2 = new Horoscopepanel2(m_mainView["fla_mc2"] as MovieClip);
         m_mc3 = new Horoscopepanel3(m_mainView["fla_mc3"] as MovieClip);
         m_tip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "<font color=\'#00FF00\'> 翻牌规则：</font>\n<font color=\'#FFFF00\'>※</font>每次翻牌消耗【星象沙漏*1】，可通过累计登录领取或者商城购买获得\n<font color=\'#FFFF00\'>※</font>共有【太阳】【月亮】【星星】【权杖国王】【权杖王后】【圣杯国王】【圣杯王后】【宝剑国王】【宝剑王后】【星币国王】【星币王后】11张牌，每张牌都有其对应的奖励\n<font color=\'#FFFF00\'>※</font>达到对应的翻牌次数可领取对应的翻牌礼包\n<font color=\'#FFFF00\'>※</font>翻出塔罗牌可获得其对应的物品，【星辰之眼】可用于在【迷踪星市】兑换多种活动指定兑换材料\n<font color=\'#FFFF00\'>※</font>奖品概率与可获得【星辰之眼】数量如下:\n\n太阳（<font color=\'#FFFF00\'>0.92%</font>） 100\n月亮（<font color=\'#FFFF00\'>1.90%</font>） 高级洗魂珠*1\n星星（<font color=\'#FFFF00\'>3.18%</font>） 黄阶纹章*3\n权杖国王（<font color=\'#FFFF00\'>8.00%</font>） 10\n权杖王后（<font color=\'#FFFF00\'>8.00%</font>） 10\n圣杯国王（<font color=\'#FFFF00\'>11.00%</font>） 8\n圣杯王后（<font color=\'#FFFF00\'>11.00%</font>） 8\n宝剑国王（<font color=\'#FFFF00\'>13.00%</font>） 5\n宝剑王后（<font color=\'#FFFF00\'>13.00%</font>） 5\n星币国王（<font color=\'#FFFF00\'>15.00%</font>） 3\n星币王后（<font color=\'#FFFF00\'>15.00%</font>） 3\n";
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.closeCard();
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Horoscope";
         mainViewClass = "HoroscopePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         HoroscopeControl.getInstance().isOpen = true;
      }
      
      override public function hide() : void
      {
         super.hide();
         this.closeCard();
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
               m_mc1.update();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               m_mc2.update();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               m_mc3.update();
         }
      }
      
      public function startAnimation() : void
      {
         m_mc1.AnimationStart();
      }
      
      public function closeCard() : void
      {
         m_mc1.showNotStart();
      }
   }
}

