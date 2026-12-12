package func.lantern.ui
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.lantern.FestiveLanternControl;
   import func.testQuestion.SubTestQuestionData;
   import func.testQuestion.SubTestQuestionUI;
   import render.role.PlayerFashion;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_playerName;
   import wx.core.UIComponent;
   
   public class FestiveLanternGuessRiddle extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_playerName:F_playerName;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_questionUI:SubTestQuestionUI;
      
      private var m_bitmapChunmaomao:ResetBitmap;
      
      public function FestiveLanternGuessRiddle()
      {
         super();
         this.hasMask = true;
      }
      
      override protected function measure() : void
      {
         this.measuredHeight = m_content.height;
         this.measuredWidth = m_content.width;
      }
      
      override protected function createChildren() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_Lantern_GuessRiddle_Mc") as MovieClip;
         this.addElementAt(m_content,0);
         m_playerName = new F_playerName(m_content["fla_txtPlayerName"] as TextField);
         var _loc1_:MovieClip = m_content["fla_mcPlayerHolder"] as MovieClip;
         m_playerFashion = new PlayerFashion();
         m_playerFashion.renderBackground(false);
         m_playerFashion.setNationIconVisible(false);
         _loc1_.addChild(m_playerFashion);
         m_questionUI = new SubTestQuestionUI(m_content["fla_mcRiddle"] as MovieClip,3,submitAnswer);
         m_bitmapChunmaomao = new ResetBitmap();
         m_bitmapChunmaomao.getBitmapDataByStr("scene_touxiang_chunmaomao");
         m_bitmapChunmaomao.scaleX = 0.5;
         m_bitmapChunmaomao.scaleY = 0.5;
         m_bitmapChunmaomao.x = 148;
         m_bitmapChunmaomao.y = 132;
         this.addElement(m_bitmapChunmaomao);
      }
      
      private function submitAnswer(param1:int) : void
      {
         FestiveLanternControl.getInstance().requestAnswerRiddle(param1);
      }
      
      public function openInit(param1:PlayerData, param2:int) : void
      {
         var _loc3_:SubTestQuestionData = FestiveLanternControl.getInstance().getRiddleById(param2);
         if(_loc3_)
         {
            if(param1.name == "纯猫猫")
            {
               m_playerFashion.visible = false;
               m_bitmapChunmaomao.visible = true;
            }
            else
            {
               m_playerFashion.visible = true;
               m_bitmapChunmaomao.visible = false;
               m_playerFashion.reset(param1);
            }
            m_playerName.update(param1);
            m_questionUI.reset(_loc3_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("这个花灯里没有谜题，再换一个试试吧");
            this.hide();
         }
      }
   }
}

