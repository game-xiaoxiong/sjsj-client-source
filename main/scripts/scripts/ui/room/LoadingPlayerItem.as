package ui.room
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import render.role.Player4TeamView;
   
   public class LoadingPlayerItem
   {
      
      private var m_mcContent:MovieClip;
      
      private var m_txtPlayerName:TextField;
      
      private var m_txtLoadingState:TextField;
      
      private var m_mcLoadingPlayerMask:MovieClip;
      
      private var m_playerData:PlayerData;
      
      private var m_playerImage:Player4TeamView;
      
      public function LoadingPlayerItem(param1:MovieClip, param2:int)
      {
         super();
         if(!param1)
         {
            throw new Error("不能用空内容来生房间loading玩家项目");
         }
         this.m_mcContent = param1;
         this.getName();
      }
      
      private function getName() : void
      {
         m_txtPlayerName = this.m_mcContent.fla_txtPlayerName;
         m_txtPlayerName.mouseEnabled = false;
         m_txtLoadingState = this.m_mcContent.fla_txtLoadingState;
         m_txtLoadingState.mouseEnabled = false;
         m_mcLoadingPlayerMask = this.m_mcContent.fla_mcLoadingPlayerMask;
      }
      
      public function set playerData(param1:PlayerData) : void
      {
         this.m_playerData = param1;
         if(this.m_playerData)
         {
            m_playerData.x = 46;
            m_playerData.y = 170;
            if(!this.m_playerImage)
            {
               this.m_playerImage = new Player4TeamView(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
               this.m_playerImage.mask = this.m_mcLoadingPlayerMask;
               this.m_mcContent.addChildAt(this.m_playerImage,this.m_mcContent.getChildIndex(this.m_mcLoadingPlayerMask));
               m_playerImage.select = false;
               m_playerImage.mouseEnabled = false;
               this.m_playerImage.stopRenderShadowAndName(true);
            }
            this.m_playerImage.reset(this.m_playerData);
            this.m_mcLoadingPlayerMask.visible = false;
            this.m_txtPlayerName.text = this.m_playerData.name;
            this.m_txtLoadingState.text = "连接中...";
            this.m_mcContent.visible = true;
         }
         else
         {
            this.m_mcContent.visible = false;
         }
      }
      
      public function setLoadProgress(param1:Number) : void
      {
         this.m_txtLoadingState.text = "加载中: " + param1 * 100 + "%";
      }
      
      public function loadComplete() : void
      {
         this.m_txtLoadingState.text = "加载完毕";
      }
      
      public function linkComplete() : void
      {
         this.m_txtLoadingState.text = "连接完毕";
      }
   }
}

