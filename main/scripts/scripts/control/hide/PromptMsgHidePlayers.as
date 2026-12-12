package control.hide
{
   import control.prompt.message.AbsPromptMessage;
   import flash.geom.Point;
   import ui.sceneMovie.ItemToBackpack;
   
   public class PromptMsgHidePlayers extends AbsPromptMessage
   {
      
      public function PromptMsgHidePlayers()
      {
         super();
      }
      
      override public function get type() : int
      {
         return 2;
      }
      
      override public function get content() : String
      {
         return "当前场景玩家过多，建议您隐藏玩家？（您也可以通过界面右上侧的隐藏/显示玩家按钮进行调整）";
      }
      
      override public function onYes(param1:Object = null) : void
      {
         ItemToBackpack.getInstance().addItem("SJ_mapBar_HidePlayer",new Point(500,300),new Point(854,15));
         HidePlayerControl.getInstance().pushCurMapDonotHidePlayer();
      }
      
      override public function onNo() : void
      {
         HidePlayerControl.getInstance().pushCurMapDonotHidePlayer();
      }
      
      override public function onClose() : void
      {
         HidePlayerControl.getInstance().pushCurMapDonotHidePlayer();
      }
   }
}

