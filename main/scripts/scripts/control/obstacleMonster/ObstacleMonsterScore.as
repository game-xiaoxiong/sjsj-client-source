package control.obstacleMonster
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ObstacleMonsterScore extends UIComponent
   {
      
      private var m_contentMachao:MovieClip;
      
      private var m_txtCount:F_label;
      
      private var m_progressBar:F_progressBar;
      
      private var m_tubiao:MovieClip;
      
      public function ObstacleMonsterScore()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         m_contentMachao = Global.g_ResourcesManager.getResForDisObj("SJ_Instance_Parkour") as MovieClip;
         m_contentMachao.x = 686;
         m_contentMachao.y = 12;
         m_contentMachao.visible = false;
         this.addChild(m_contentMachao);
         m_txtCount = new F_label(m_contentMachao["fla_txtCount"] as TextField);
         m_txtCount.bold = true;
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("SJ_Instance_Parkour_Progress");
         if(_loc1_["fla_kuaipao_tubiao"])
         {
            m_tubiao = _loc1_["fla_kuaipao_tubiao"];
            m_tubiao.gotoAndStop(2);
         }
         m_progressBar = new F_progressBar(_loc1_ as MovieClip);
         m_progressBar.x = 50;
         m_progressBar.y = 20;
         m_progressBar.visible = false;
         this.addChild(m_progressBar.getSelf());
      }
      
      public function set parkourType(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
            case 2:
               m_progressBar.visible = false;
               m_contentMachao.visible = true;
               break;
            case 1:
               m_progressBar.visible = true;
               m_contentMachao.visible = false;
         }
      }
      
      public function set maxScore(param1:int) : void
      {
         m_progressBar.maxValue = param1;
      }
      
      public function set score(param1:int) : void
      {
         m_txtCount.text = "x" + param1;
         m_progressBar.nowValue = param1;
      }
   }
}

