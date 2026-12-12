package ui.pkkingevaluate
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import uiComponent.movieClip.F_page;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   
   public class PKKingEvaluateExplain extends WindowPage
   {
      
      private var m_mcPage:F_page;
      
      private var m_mcPictures:MovieClip;
      
      private var m_txtDes:F_label;
      
      public function PKKingEvaluateExplain(param1:MovieClip, param2:int, param3:DisplayObjectContainer = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initName() : void
      {
         m_mcPictures = m_content["fla_mcTxt"] as MovieClip;
         m_mcPage = new F_page(m_content["fla_mcPage"] as MovieClip);
         m_txtDes = new F_label(m_mcPictures["fla_txtInfo"] as TextField);
         m_mcPage.maxPage = 2;
         m_mcPage.addEventListener("change",onPageChange);
         this.updatePage();
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.updatePage();
      }
      
      private function updatePage() : void
      {
         m_mcPictures.gotoAndStop(m_mcPage.currentPage);
         switch(int(m_mcPage.currentPage) - 1)
         {
            case 0:
               m_txtDes.text = "\n1、张春华【脱兔踏泉】技能优化\n2、魔张角u每段蓝耗提升至16点\n3、魔张角u3无倒地击飞取消，变更为击退\n4、神孙权【剑玺兜鍪】蓝耗，cd大幅增加\n5、神孙权【临渊审判】2阶状态消失时会回到1阶状态，而不是直接消失\n6、神孙权临渊审判2强化攻击内置cd增加1.5秒\n7、神孙权天赋技能cd增加";
               break;
            case 1:
               m_txtDes.text = "\n8、魔曹操【裂星坠击】，优化身侧判定，更改受击位移使其更易被地火击中\n9、魔曹操【猎魂追斩】连段响应时间增加至2秒，优化身下判定及身侧判定\n10、曹节普攻和跳击范围优化，现与动画范围一致\n11、吕布天赋全等级蓝耗增加";
         }
      }
      
      override public function addInit() : void
      {
         m_mcPage.addEventListener("change",onPageChange);
      }
      
      override public function removeInit() : void
      {
         m_mcPage.removeEventListener("change",onPageChange);
      }
   }
}

