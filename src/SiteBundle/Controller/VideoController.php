namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

class VideoController extends AbstractController
{
    /**
     * @Route("/video", name="video")
     */
    public function showVideo(): Response
    {
        $videoUrl = 'https://www.example.com/path/to/your/video.mp4';

        return $this->render('video/show.html.twig', [
            'videoUrl' => $videoUrl,
        ]);
    }
}